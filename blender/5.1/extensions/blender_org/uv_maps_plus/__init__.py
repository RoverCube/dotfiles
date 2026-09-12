'''
Copyright (C) 2025 JR3DFUL

This file is part of UV Maps+ (Uv Maps Plus).

UV Maps+ (Uv Maps Plus) is free software; you can redistribute it and/or
modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; either version 3
of the License, or (at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; if not, see <https://www.gnu.org/licenses>.
'''

import bpy, bmesh
from bpy.types import Operator, Menu, Panel, UIList
from bpy.app.handlers import undo_post, redo_post

# Variable Key: _s=sync_state, _c=clipboard, _p=pending, _sk=skip_undo, _lu=last_uv, _lm=last_mode
# Function Key: M=Meshes, N=Names, B=Backup, R=Rebuild, nn=new_name, E=Ensure, rd=redraw, um=uv_match, Sa=SetActive, ds=deferred_sync, cs=check_sync, ou=on_undo
_s, _c, _p, _sk, _lu, _lm = {}, {}, None, False, None, None

def M(c): return [o for o in c.selected_objects if o.type == 'MESH' and o.data]
def N(m): return [l.name for l in m.uv_layers]
def B(m): return {l.name: (c := [0.0]*(len(m.loops)*2), l.data.foreach_get('uv', c), c)[2] for l in m.uv_layers}
def R(m, names, data, idx):
    r = next((l.name for l in m.uv_layers if l.active_render), None)
    while m.uv_layers: m.uv_layers.remove(m.uv_layers[0])
    for n in names:
        a = m.attributes.new(name=n, type='FLOAT2', domain='CORNER')
        if data.get(n): a.data.foreach_set('vector', data[n])
    if r in names: m.uv_layers[r].active_render = True
    if names and 0 <= idx < len(names): m.uv_layers.active_index = idx
    m.update()
def nn(objs, base="UVMap"):
    used = {l.name for o in objs for l in o.data.uv_layers}
    if base not in used: return base
    i = 1
    while f"{base}.{i:03d}" in used: i += 1
    return f"{base}.{i:03d}"
def E(m, name):
    if name not in N(m):
        b = B(m); b[name] = [0.0]*len(m.loops)*2
        R(m, N(m)+[name], b, m.uv_layers.active_index if m.uv_layers else 0)
def rd():
    for a in bpy.context.screen.areas: a.tag_redraw()
def um(c):
    o = M(c)
    return len(o) <= 1 or all(N(x.data) == N(c.object.data) for x in o)

def Sa(uv, objs):
    global _lu
    if not uv: return
    for o in objs:
        m, n = o.data, N(o.data)
        if uv in n and (not m.uv_layers.active or m.uv_layers.active.name != uv):
            m.uv_layers.active = m.uv_layers[uv]
    for o in objs:
        m = o.data
        _s[m.name] = {'active': uv, 'render': next((l.name for l in m.uv_layers if l.active_render), None), 'names': N(m)}
    _lu = uv; rd()

def ds():
    global _p, _lu
    _p = None
    if _sk: return None
    c = bpy.context
    if not c.object or c.object.type != 'MESH': return None
    objs = M(c)
    if len(objs) <= 1: return None
    m = c.object.data
    if not m.uv_layers: return None
    k, cur = m.name, {'active': m.uv_layers.active.name if m.uv_layers.active else None, 'render': next((l.name for l in m.uv_layers if l.active_render), None), 'names': N(m)}
    if k in _s and _s[k] != cur:
        last, chg = _s[k], False
        for o in objs:
            if o.data == m: continue
            om, on = o.data, N(o.data)
            if cur['active'] != last.get('active') and cur['active'] in on:
                om.uv_layers.active = om.uv_layers[cur['active']]; chg = True
            if cur['render'] != last.get('render') and cur['render'] in on:
                om.uv_layers[cur['render']].active_render = True
            ln = last.get('names', [])
            if len(ln) == len(cur['names']):
                for old, new in zip(ln, cur['names']):
                    if old != new and old in on and new not in on: om.uv_layers[old].name = new
        if chg and cur['active']: _lu = cur['active']
        rd()
    _s[k] = cur
    return None

def cs(c):
    global _p, _lm
    if _sk or not c.object or c.object.type != 'MESH': return
    objs = M(c)
    if len(objs) <= 1: return
    m = c.object.data
    if not m.uv_layers: return
    mode = c.object.mode
    if mode == 'EDIT' and _lm != 'EDIT':
        t = m.uv_layers.active.name if m.uv_layers.active else None
        if t: bpy.app.timers.register(lambda: Sa(t, M(bpy.context)), first_interval=0)
    _lm = mode
    for k in [k for k in _s if k not in bpy.data.meshes]: del _s[k]
    k, cur = m.name, {'active': m.uv_layers.active.name if m.uv_layers.active else None, 'render': next((l.name for l in m.uv_layers if l.active_render), None), 'names': N(m)}
    if k not in _s: _s[k] = cur
    elif _s[k] != cur and _p is None: _p = True; bpy.app.timers.register(ds, first_interval=0)

def ou(scene):
    global _sk
    _sk = True
    def r():
        global _sk
        _sk = False
        c = bpy.context
        if not c.object or c.object.type != 'MESH': return None
        objs = M(c)
        if len(objs) <= 1: return None
        t = _lu or (c.object.data.uv_layers.active.name if c.object.data.uv_layers and c.object.data.uv_layers.active else None)
        if t: Sa(t, objs)
        return None
    bpy.app.timers.register(r, first_interval=0)

class UV_OT_add(Operator):
    bl_idname, bl_label, bl_options = "uv.add_map", "Add UV Map", {'REGISTER', 'UNDO'}
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT'
    def execute(s, c):
        objs = M(c) or [c.object]; name = nn(objs)
        for o in objs: E(o.data, name)
        c.object.data.uv_layers.active = c.object.data.uv_layers[name]; rd()
        return {'FINISHED'}

class UV_OT_remove(Operator):
    bl_idname, bl_label, bl_options = "uv.remove_map", "Remove UV Map", {'REGISTER', 'UNDO'}
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and c.object.data.uv_layers.active
    def execute(s, c):
        name = c.object.data.uv_layers.active.name
        for o in M(c) or [c.object]:
            m = o.data
            if name in N(m):
                b, n = B(m), N(m); i = n.index(name); del b[name]; n.remove(name)
                R(m, n, b, min(i, len(n)-1) if n else -1)
        rd(); return {'FINISHED'}
    def invoke(s, c, e):
        name = c.object.data.uv_layers.active.name
        if sum(1 for o in M(c) if name in N(o.data)) > 1: return c.window_manager.invoke_confirm(s, e, message="Remove from all selected?")
        return s.execute(c)

class UV_OT_duplicate(Operator):
    bl_idname, bl_label, bl_options = "uv.duplicate_map", "Duplicate UV Map", {'REGISTER', 'UNDO'}
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and c.object.data.uv_layers.active
    def execute(s, c):
        orig = c.object.data.uv_layers.active.name
        objs = [o for o in M(c) or [c.object] if orig in N(o.data)]; name = nn(objs, orig)
        for o in objs:
            m = o.data; b, n = B(m), N(m); i = n.index(orig); n.insert(i+1, name); b[name] = b[orig][:]
            R(m, n, b, i+1 if o == c.object else m.uv_layers.active_index)
        rd(); return {'FINISHED'}

class UV_OT_move(Operator):
    bl_idname, bl_label, bl_options = "uv.move_map", "Move UV Map", {'REGISTER', 'UNDO'}
    direction: bpy.props.EnumProperty(items=[('UP','',''),('DOWN','',''),('TOP','',''),('BOTTOM','','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and len(c.object.data.uv_layers) > 1
    def execute(s, c):
        name = c.object.data.uv_layers.active.name; objs = M(c) if um(c) else [c.object]; na = None
        for o in objs or [c.object]:
            m, n = o.data, N(o.data)
            if name not in n: continue
            i = n.index(name); t = {'UP': i-1, 'DOWN': i+1, 'TOP': 0, 'BOTTOM': len(n)-1}.get(s.direction, i)
            if t == i or t < 0 or t >= len(n): continue
            n.insert(t, n.pop(i)); R(m, n, B(m), t)
            if o == c.object: na = n[t]
        if na and len(objs) > 1:
            for o in objs:
                if na in N(o.data): o.data.uv_layers.active = o.data.uv_layers[na]
        rd(); return {'FINISHED'}

class UV_OT_reorder(Operator):
    bl_idname, bl_label, bl_options = "uv.reorder_maps", "Reorder UV Maps", {'REGISTER', 'UNDO'}
    mode: bpy.props.EnumProperty(items=[('SORT','Sort A-Z',''),('REVERSE','Reverse','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and len(c.object.data.uv_layers) > 1
    def execute(s, c):
        for o in M(c) if um(c) else [c.object]:
            m, n = o.data, N(o.data); a = m.uv_layers.active.name if m.uv_layers.active else None
            n.sort() if s.mode == 'SORT' else n.reverse()
            R(m, n, B(m), n.index(a) if a in n else 0)
        rd(); return {'FINISHED'}

class UV_OT_delete(Operator):
    bl_idname, bl_label, bl_options = "uv.delete_maps", "Delete UV Maps", {'REGISTER', 'UNDO'}
    mode: bpy.props.EnumProperty(items=[('EMPTY','Empty',''),('ALL','All','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and c.object.data.uv_layers
    def execute(s, c):
        cnt = 0
        for o in M(c) or [c.object]:
            m = o.data
            if s.mode == 'ALL': cnt += len(m.uv_layers); R(m, [], {}, -1)
            else:
                b, n = B(m), N(m); empty = [x for x in n if all(v == 0.0 for v in b.get(x, [1]))]
                if empty:
                    for x in empty: del b[x]; n.remove(x)
                    a = m.uv_layers.active.name if m.uv_layers.active else None
                    R(m, n, b, n.index(a) if a in n else 0); cnt += len(empty)
        s.report({'INFO'}, f"Deleted {cnt} UV map(s)"); rd(); return {'FINISHED'}
    def invoke(s, c, e):
        if s.mode == 'ALL': return c.window_manager.invoke_confirm(s, e, message="Delete ALL UV maps?")
        return s.execute(c)

class UV_OT_batch(Operator):
    bl_idname, bl_label, bl_options = "uv.batch_maps", "Batch UV Maps", {'REGISTER', 'UNDO'}
    mode: bpy.props.EnumProperty(items=[('ORDER','Sync Order',''),('NAMES','Sync Names','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and len(M(c)) > 1
    def execute(s, c):
        if s.mode == 'ORDER':
            order = N(c.object.data)
            for o in M(c):
                if o.data == c.object.data: continue
                m, cur = o.data, N(o.data); new = [n for n in order if n in cur] + [n for n in cur if n not in order]
                a = m.uv_layers.active.name if m.uv_layers.active else None
                R(m, new, B(m), new.index(a) if a in new else 0)
        else:
            all_n = []; [all_n.append(n) for o in M(c) for n in N(o.data) if n not in all_n]
            added = sum(1 for o in M(c) for n in all_n if n not in N(o.data) and not E(o.data, n))
            s.report({'INFO'}, f"Added {added} UV map(s)")
        rd(); return {'FINISHED'}

class UV_OT_transfer(Operator):
    bl_idname, bl_label, bl_options = "uv.transfer", "Transfer UV Data", {'REGISTER', 'UNDO'}
    mode: bpy.props.EnumProperty(items=[('SEL','Selected',''),('ALL','All',''),('REP','Replace','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH' and c.object.mode == 'OBJECT' and c.object.data.uv_layers and len(M(c)) > 1
    def execute(s, c):
        src = c.object.data; names = [src.uv_layers.active.name] if s.mode == 'SEL' else N(src); ok = skip = 0
        for o in M(c):
            if o.data == src: continue
            t = o.data
            if len(src.loops) != len(t.loops): skip += 1; continue
            if s.mode == 'REP': R(t, [], {}, -1)
            for n in names:
                E(t, n); d = [0.0]*len(src.loops)*2; src.uv_layers[n].data.foreach_get('uv', d); t.uv_layers[n].data.foreach_set('uv', d)
            ok += 1
        s.report({'INFO'} if ok else {'WARNING'}, f"Transferred to {ok}" + (f", skipped {skip}" if skip else "")); rd(); return {'FINISHED'}
    def invoke(s, c, e): return c.window_manager.invoke_confirm(s, e, message="Replace all UV maps?") if s.mode == 'REP' else s.execute(c)

class UV_OT_clipboard(Operator):
    bl_idname, bl_label, bl_options = "uv.clipboard", "UV Clipboard", {'REGISTER', 'UNDO'}
    mode: bpy.props.EnumProperty(items=[('COPY','Copy',''),('PASTE','Paste','')])
    @classmethod
    def poll(cls, c): return c.object and c.object.mode == 'EDIT' and c.object.data.uv_layers.active
    def execute(s, c):
        objs = [o for o in M(c) if o.mode == 'EDIT' and o.data.uv_layers.active]
        if not objs: return {'CANCELLED'}
        if s.mode == 'COPY':
            _c.clear(); total = 0
            for o in objs:
                bm = bmesh.from_edit_mesh(o.data); uv = bm.loops.layers.uv.active
                if not uv: continue
                for f in bm.faces:
                    for l in f.loops:
                        if l.uv_select_vert: _c[(o.name, l.index)] = l[uv].uv.copy(); total += 1
            s.report({'INFO'}, f"Copied {total} UVs")
        else:
            if not _c: s.report({'WARNING'}, "Nothing to paste"); return {'CANCELLED'}
            total = 0
            for o in objs:
                bm = bmesh.from_edit_mesh(o.data); uv = bm.loops.layers.uv.active
                if not uv: continue
                for f in bm.faces:
                    for l in f.loops:
                        k = (o.name, l.index)
                        if k in _c: l[uv].uv = _c[k]; total += 1
                bmesh.update_edit_mesh(o.data)
            s.report({'INFO'}, f"Pasted {total} UVs")
        return {'FINISHED'}

class MESH_UL_uvmaps_plus(UIList):
    def draw_item(s, c, layout, data, item, icon, active_data, active_propname, index):
        if s.layout_type in {'DEFAULT', 'COMPACT'}:
            if index >= 8: layout.alert = True
            layout.prop(item, "name", text="", emboss=False, icon_value=icon)
            layout.prop(item, "active_render", text="", icon='RESTRICT_RENDER_OFF' if item.active_render else 'RESTRICT_RENDER_ON', emboss=False)
        else: layout.label(text="", icon_value=icon)

class UV_MT_specials(Menu):
    bl_idname, bl_label = "UV_MT_specials", "UV Map Specials"
    def draw(s, c):
        l = s.layout
        l.operator(UV_OT_reorder.bl_idname, text="Sort A-Z", icon='SORTALPHA').mode = 'SORT'
        l.operator(UV_OT_reorder.bl_idname, text="Reverse", icon='SORT_DESC').mode = 'REVERSE'
        l.separator()
        l.operator(UV_OT_move.bl_idname, text="Move to Top", icon='TRIA_UP_BAR').direction = 'TOP'
        l.operator(UV_OT_move.bl_idname, text="Move to Bottom", icon='TRIA_DOWN_BAR').direction = 'BOTTOM'
        l.separator()
        l.operator(UV_OT_duplicate.bl_idname, icon='DUPLICATE')
        l.operator(UV_OT_delete.bl_idname, text="Delete Empty", icon='TRASH').mode = 'EMPTY'
        l.operator(UV_OT_delete.bl_idname, text="Delete All", icon='TRASH').mode = 'ALL'
        if len(M(c)) > 1:
            l.separator(); l.label(text="Batch", icon='OBJECT_DATA')
            l.operator(UV_OT_batch.bl_idname, text="Sync Order", icon='SORTSIZE').mode = 'ORDER'
            l.operator(UV_OT_batch.bl_idname, text="Sync Names", icon='FONT_DATA').mode = 'NAMES'
            l.separator(); l.label(text="Transfer", icon='UV')
            l.operator(UV_OT_transfer.bl_idname, text="Selected UV", icon='FORWARD').mode = 'SEL'
            l.operator(UV_OT_transfer.bl_idname, text="All UVs", icon='FORWARD').mode = 'ALL'
            l.operator(UV_OT_transfer.bl_idname, text="Replace All", icon='FILE_REFRESH').mode = 'REP'

class UVMAPSPLUS_PT_panel(Panel):
    bl_idname, bl_label = "UVMAPSPLUS_PT_panel", "UV Maps+"
    bl_space_type, bl_region_type, bl_context = 'PROPERTIES', 'WINDOW', "data"
    @classmethod
    def poll(cls, c): return c.object and c.object.type == 'MESH'
    def draw(s, c):
        cs(c)
        l, m, uvs = s.layout, c.object.data, c.object.data.uv_layers
        row = l.row()
        row.template_list("MESH_UL_uvmaps_plus", "", m, "uv_layers", uvs, "active_index", rows=5 if uvs else 2)
        col = row.column(align=True)
        col.operator(UV_OT_add.bl_idname, icon='ADD', text="")
        col.operator(UV_OT_remove.bl_idname, icon='REMOVE', text="")
        col.separator(); col.menu(UV_MT_specials.bl_idname, icon='DOWNARROW_HLT', text="")
        if uvs: col.separator(); col.operator(UV_OT_move.bl_idname, text="", icon='TRIA_UP').direction = 'UP'; col.operator(UV_OT_move.bl_idname, text="", icon='TRIA_DOWN').direction = 'DOWN'
        sel = M(c)
        if len(sel) > 1 and c.object.mode == 'OBJECT': l.box().label(text=f"Batch: {len(sel)} objects", icon='OBJECT_DATA')
        if uvs and uvs.active_index >= 8: b = l.box(); b.alert = True; b.label(text="Slot 9+ not visible in UV Editor. Move to slot 1-8 to edit.", icon='ERROR')
        if c.object.mode == 'EDIT':
            row = l.row(align=True)
            row.operator(UV_OT_clipboard.bl_idname, text="Copy", icon='COPYDOWN').mode = 'COPY'
            row.operator(UV_OT_clipboard.bl_idname, text="Paste", icon='PASTEDOWN').mode = 'PASTE'

classes = (UV_OT_add, UV_OT_remove, UV_OT_duplicate, UV_OT_move, UV_OT_reorder, UV_OT_delete, UV_OT_batch, UV_OT_transfer, UV_OT_clipboard, MESH_UL_uvmaps_plus, UV_MT_specials, UVMAPSPLUS_PT_panel)
_d = None

def register():
    global _d
    for n in ('DATA_PT_uv_texture', 'DATA_PT_mesh_uv_maps'):
        if hasattr(bpy.types, n):
            try: _d = getattr(bpy.types, n); bpy.utils.unregister_class(_d); break
            except: pass
    for c in classes: bpy.utils.register_class(c)
    if ou not in undo_post: undo_post.append(ou)
    if ou not in redo_post: redo_post.append(ou)

def unregister():
    if ou in undo_post: undo_post.remove(ou)
    if ou in redo_post: redo_post.remove(ou)
    for c in reversed(classes):
        try: bpy.utils.unregister_class(c)
        except: pass
    if _d:
        try: bpy.utils.register_class(_d)
        except: pass