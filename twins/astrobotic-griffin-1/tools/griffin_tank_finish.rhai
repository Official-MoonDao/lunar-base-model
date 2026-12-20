// Shared finish-authoring helpers: typed edit ops, presentation-study values
// and standard materials. Presentation study only: no measured optical or
// thermal flight properties.
import "lunco://scripting/tools/sysml_requirements" as sysml_requirements;

fn add(parent,name,kind) {
    #{AddPrim:#{edit_target:"@root@",parent_path:parent,name:name,type_name:kind,reference:(),reference_prim_path:()}}
}
fn attr(path,name,kind,value) {
    #{SetAttribute:#{edit_target:"@root@",path:path,name:name,type_name:kind,value:value}}
}
fn binding(path,material) {
    #{SetRelationship:#{edit_target:"@root@",path:path,name:"material:binding",targets:[material]}}
}
fn foil_value(model,name) {
    let value=model.value("GriffinVisualConfigurationRequirements::GriffinVisualConfiguration::"+name);
    if value==(){throw("Missing source-owned insulation appearance: "+name);}
    value
}
fn study(name) {
    if name=="insulationColor" {
        return foil_value(sysml_requirements::model(),"bodySkinDisplayColor");
    }
    let m=sysml_model("twin:/requirements/griffin_presentation_study.sysml");
    let value=m.value("GriffinPresentationStudy::HardwareFinish::"+name);
    if value==(){throw("Missing presentation study datum: "+name);}
    value
}
fn color_text(value) {"("+value[0]+", "+value[1]+", "+value[2]+")"}
fn study_material(ops,root,name,prefix) {
    material(ops,root,name,color_text(study(prefix+"Color")),study(prefix+"Metallic").to_string(),study(prefix+"Roughness").to_string())
}
fn insulation_ops(shader,inputs) {
    let model=sysml_requirements::model();
    let ops=[];
    for field in inputs {
        let v=foil_value(model,field.source);
        let name="inputs:"+field.input;
        ops.push(if field.color {attr(shader,name,"color3f",color_text(v))}
                 else {attr(shader,name,"float",v.to_string())});
    }
    ops
}
fn material(ops,root,name,color,metallic,roughness) {
    let p=root+"/"+name;
    ops.push(add(root,name,"Material"));
    ops.push(add(p,"Surface","Shader"));
    ops.push(attr(p+"/Surface","info:id","token","\"UsdPreviewSurface\""));
    ops.push(attr(p+"/Surface","outputs:surface","token","\"\""));
    ops.push(attr(p+"/Surface","inputs:diffuseColor","color3f",color));
    ops.push(attr(p+"/Surface","inputs:metallic","float",metallic));
    ops.push(attr(p+"/Surface","inputs:roughness","float",roughness));
    ops.push(#{SetConnection:#{edit_target:"@root@",path:p,name:"outputs:surface",type_name:"token",sources:[p+"/Surface.outputs:surface"]}});
    ops
}
