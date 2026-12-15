function x3d_ifs(; pstn=[0.0, 0.0, 0.0], rotn=[0.0, 0.0, 1.0, 0.0],
                   vert=[[0.0, 0.0, 0.0] [1.0, 0.0, 0.0] [1.0, 1.0, 0.0] [0.0, 1.0, 0.0]],
                   faces=[0, 1, 2, 3, -1], col=[0.3, 0.4, 0.9], tran=0.0)

    per_face_colors = size(col,2) > 1
    face_count = count(==(-1), faces)

    if per_face_colors
        color_values = join([join(col[:, j], " ") for j in axes(col, 2)], ", ")
        color_indices = face_count == 0 ? "" : join(0:(face_count - 1), " ")
        material_colors = "emissiveColor='0 0 0' diffuseColor='1 1 1'"
        color_node = "<Color color='$(color_values)'></Color>"
        color_attributes = "colorPerVertex='false' colorIndex='$(color_indices)'"
    else
        cs = join(col, " ")
        material_colors = "emissiveColor='$(cs)' diffuseColor='$(cs)'"
        color_node = ""
        color_attributes = ""
    end

    s = ""
    n = size(pstn, 2)

    for i in 1:n
        ps = join(pstn[:, i], " ")
        rs = join(rotn[:, i], " ")
        tran_s = tran > 0 ? " transparency='$(tran)'" : ""

        coord_idx = join([join(faces[:, j], " ") for j in axes(faces, 2)], "\n")
        pts = join([join(vert[:, j], " ") for j in axes(vert, 2)], ",\n")

        s *= """
<Transform translation='$(ps)' rotation='$(rs)'>
 <Shape>
  <Appearance>
   <Material $(material_colors)$(tran_s)></Material>
  </Appearance>
  <IndexedFaceSet coordIndex='$(coord_idx)' solid='false' $(color_attributes)>
   <Coordinate point='$(pts)'></Coordinate>
   $(color_node)
  </IndexedFaceSet>
 </Shape>
</Transform>\n"""
    end
    return s
end