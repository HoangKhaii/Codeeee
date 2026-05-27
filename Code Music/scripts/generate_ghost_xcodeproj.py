#!/usr/bin/env python3
"""
Generate GhostCallAI.xcodeproj with PBXGroups mirroring the on-disk folder tree.
Standard layout: App / Core / Features / Shared / Resources
"""
import os
import uuid
from pathlib import Path

ROOT = Path(r"c:\Code Music")
SRC = ROOT / "GhostCallAI"
OUT = ROOT / "GhostCallAI.xcodeproj" / "project.pbxproj"

PROJECT = "A10000000000000000000001"
TARGET = "A10000000000000000000002"
SOURCES_PHASE = "A10000000000000000000003"
RESOURCES_PHASE = "A10000000000000000000004"
FRAMEWORKS_PHASE = "A10000000000000000000005"
MAIN_GROUP = "A10000000000000000000006"
PRODUCTS_GROUP = "A10000000000000000000007"
APP_PRODUCT = "A10000000000000000000008"
TARGET_CONFIG_LIST = "A10000000000000000000009"
PROJECT_CONFIG_LIST = "A1000000000000000000000A"
DEBUG_PROJECT = "A1000000000000000000000B"
RELEASE_PROJECT = "A1000000000000000000000C"
DEBUG_TARGET = "A1000000000000000000000D"
RELEASE_TARGET = "A1000000000000000000000E"
TARGET_GROUP = "A1000000000000000000000F"


def xid():
    return uuid.uuid4().hex[:24].upper()


# group_id -> {name, path, children: [file_ref_id|group_id], is_group}
groups = {}
file_refs = {}  # rel_path -> (ref_id, build_id|None)
build_files = []
resource_build_files = []

# Target root group
groups[TARGET_GROUP] = {
    "name": "GhostCallAI",
    "path": "GhostCallAI",
    "children": [],
    "is_group": True,
}


def ensure_group(rel_parts):
    """Create group chain GhostCallAI/Core/Models -> group ids."""
    if not rel_parts:
        return TARGET_GROUP
    parent_parts = rel_parts[:-1]
    parent_id = ensure_group(parent_parts) if parent_parts else TARGET_GROUP
    folder_name = rel_parts[-1]
    rel_path = "/".join(rel_parts)
    group_key = f"grp:{rel_path}"
    if group_key in groups:
        return group_key
    gid = xid()
    groups[group_key] = {
        "id": gid,
        "name": folder_name,
        "path": folder_name,
        "children": [],
        "is_group": True,
        "parent_key": parent_parts and f"grp:{'/'.join(parent_parts)}" or TARGET_GROUP,
    }
    groups[parent_parts and f"grp:{'/'.join(parent_parts)}" or TARGET_GROUP]["children"].append(gid)
    groups[group_key]["id"] = gid
    return group_key


def add_file(abs_path: Path):
    rel = abs_path.relative_to(SRC).as_posix()
    parts = rel.split("/")
    parent_key = ensure_group(parts[:-1]) if len(parts) > 1 else TARGET_GROUP

    ref_id = xid()
    name = abs_path.name

    if rel.endswith(".swift"):
        build_id = xid()
        file_refs[rel] = (ref_id, build_id, "swift")
        build_files.append((build_id, ref_id, rel, name))
        groups[parent_key]["children"].append(ref_id)
    elif rel.endswith(".xcassets"):
        build_id = xid()
        file_refs[rel] = (ref_id, build_id, "assets")
        resource_build_files.append((build_id, ref_id, rel))
        groups[parent_key]["children"].append(ref_id)
    elif rel.endswith(".plist"):
        file_refs[rel] = (ref_id, None, "plist")
        groups[parent_key]["children"].append(ref_id)


for path in sorted(SRC.rglob("*")):
    if path.name.startswith("."):
        continue
    rel = path.relative_to(SRC).as_posix()
    if path.is_dir() and path.suffix == ".xcassets":
        add_file(path)
        continue
    if not path.is_file():
        continue
    if ".xcassets/" in rel:
        continue
    add_file(path)

# Flatten groups for output - assign ids to TARGET_GROUP
groups[TARGET_GROUP]["id"] = TARGET_GROUP

lines = []
L = lines.append

L("// !$*UTF8*$!")
L("{")
L("\tarchiveVersion = 1;")
L("\tclasses = {};")
L("\tobjectVersion = 56;")
L("\tobjects = {")

L("\n/* Begin PBXBuildFile section */")
for build_id, ref_id, rel, _ in build_files:
    L(f"\t\t{build_id} /* {rel} in Sources */ = {{isa = PBXBuildFile; fileRef = {ref_id} /* {os.path.basename(rel)} */; }};")
for build_id, ref_id, rel in resource_build_files:
    L(f"\t\t{build_id} /* {rel} in Resources */ = {{isa = PBXBuildFile; fileRef = {ref_id} /* Assets.xcassets */; }};")
L("/* End PBXBuildFile section */")

L("\n/* Begin PBXFileReference section */")
L(f"\t\t{APP_PRODUCT} /* GhostCallAI.app */ = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = GhostCallAI.app; sourceTree = BUILT_PRODUCTS_DIR; }};")
for rel, (ref_id, build_id, kind) in sorted(file_refs.items()):
    name = os.path.basename(rel)
    if kind == "swift":
        L(f"\t\t{ref_id} /* {name} */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = {name}; sourceTree = \"<group>\"; }};")
    elif kind == "plist":
        L(f"\t\t{ref_id} /* {name} */ = {{isa = PBXFileReference; lastKnownFileType = text.plist.xml; path = {name}; sourceTree = \"<group>\"; }};")
    elif kind == "assets":
        L(f"\t\t{ref_id} /* {name} */ = {{isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; path = {name}; sourceTree = \"<group>\"; }};")
L("/* End PBXFileReference section */")

L("\n/* Begin PBXFrameworksBuildPhase section */")
L(f"\t\t{FRAMEWORKS_PHASE} /* Frameworks */ = {{isa = PBXFrameworksBuildPhase; buildActionMask = 2147483647; runOnlyForDeploymentPostprocessing = 0; files = (); }};")
L("/* End PBXFrameworksBuildPhase section */")

L("\n/* Begin PBXGroup section */")
L(f"\t\t{PRODUCTS_GROUP} /* Products */ = {{isa = PBXGroup; children = ({APP_PRODUCT}); name = Products; sourceTree = \"<group>\"; }};")


def emit_group(gkey):
    if gkey == TARGET_GROUP:
        g = groups[TARGET_GROUP]
        gid = TARGET_GROUP
    else:
        g = groups[gkey]
        gid = g["id"]
    child_ids = []
    for child in g["children"]:
        if isinstance(child, str) and len(child) == 24:
            child_ids.append(child)
        else:
            child_ids.append(child)
    # children are ref ids or group ids
    children_str = ",".join(g["children"]) if g["children"] else ""
    path_line = f'\n\t\t\tpath = {g["path"]};' if g.get("path") else ""
    name_line = f'\n\t\t\tname = {g["name"]};' if g.get("name") else ""
    L(f"\t\t{gid} /* {g['name']} */ = {{")
    L("\t\t\tisa = PBXGroup;")
    L(f"\t\t\tchildren = ({children_str});")
    if g.get("path"):
        L(f"\t\t\tpath = {g['path']};")
    if g.get("name"):
        L(f"\t\t\tname = {g['name']};")
    L('\t\t\tsourceTree = "<group>";')
    L("\t\t};")


# Emit groups depth-first (children groups before parents need reverse order)
group_keys = [k for k in groups if k != TARGET_GROUP]
group_keys.sort(key=lambda k: k.count("/"), reverse=True)
for gkey in group_keys:
    emit_group(gkey)
emit_group(TARGET_GROUP)

L(f"\t\t{MAIN_GROUP} = {{isa = PBXGroup; children = ({TARGET_GROUP},{PRODUCTS_GROUP}); sourceTree = \"<group>\"; }};")
L("/* End PBXGroup section */")

L("\n/* Begin PBXNativeTarget section */")
L(f"\t\t{TARGET} /* GhostCallAI */ = {{")
L("\t\t\tisa = PBXNativeTarget;")
L(f"\t\t\tbuildConfigurationList = {TARGET_CONFIG_LIST};")
L(f"\t\t\tbuildPhases = ({SOURCES_PHASE},{FRAMEWORKS_PHASE},{RESOURCES_PHASE});")
L("\t\t\tbuildRules = (); dependencies = ();")
L("\t\t\tname = GhostCallAI; productName = GhostCallAI;")
L(f"\t\t\tproductReference = {APP_PRODUCT};")
L('\t\t\tproductType = "com.apple.product-type.application";')
L("\t\t};")
L("/* End PBXNativeTarget section */")

L("\n/* Begin PBXProject section */")
L(f"\t\t{PROJECT} /* Project object */ = {{")
L("\t\t\tisa = PBXProject;")
L("\t\t\tattributes = {{BuildIndependentTargetsInParallel = 1; LastSwiftUpdateCheck = 1500; LastUpgradeCheck = 1500;")
L(f"\t\t\t\tTargetAttributes = {{{TARGET} = {{CreatedOnToolsVersion = 15.0;}};}};}};")
L(f"\t\t\tbuildConfigurationList = {PROJECT_CONFIG_LIST};")
L('\t\t\tcompatibilityVersion = "Xcode 14.0";')
L("\t\t\tdevelopmentRegion = vi;")
L("\t\t\thasScannedForEncodings = 0;")
L("\t\t\tknownRegions = (en, vi, Base);")
L(f"\t\t\tmainGroup = {MAIN_GROUP};")
L(f"\t\t\tproductRefGroup = {PRODUCTS_GROUP};")
L('\t\t\tprojectDirPath = "";')
L('\t\t\tprojectRoot = "";')
L(f"\t\t\ttargets = ({TARGET});")
L("\t\t};")
L("/* End PBXProject section */")

L("\n/* Begin PBXResourcesBuildPhase section */")
res = ",".join(b[0] for b in resource_build_files) or ""
L(f"\t\t{RESOURCES_PHASE} /* Resources */ = {{isa = PBXResourcesBuildPhase; buildActionMask = 2147483647; runOnlyForDeploymentPostprocessing = 0; files = ({res});}};")
L("/* End PBXResourcesBuildPhase section */")

L("\n/* Begin PBXSourcesBuildPhase section */")
src = ",".join(b[0] for b in build_files)
L(f"\t\t{SOURCES_PHASE} /* Sources */ = {{isa = PBXSourcesBuildPhase; buildActionMask = 2147483647; runOnlyForDeploymentPostprocessing = 0; files = ({src});}};")
L("/* End PBXSourcesBuildPhase section */")

target_cfg = """\t\t\t\tASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
\t\t\t\tASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
\t\t\t\tCODE_SIGN_STYLE = Automatic;
\t\t\t\tCURRENT_PROJECT_VERSION = 1;
\t\t\t\tDEVELOPMENT_TEAM = \"\";
\t\t\t\tENABLE_PREVIEWS = YES;
\t\t\t\tGENERATE_INFOPLIST_FILE = NO;
\t\t\t\tINFOPLIST_FILE = GhostCallAI/Resources/Info.plist;
\t\t\t\tINFOPLIST_KEY_CFBundleDisplayName = GhostCallAI;
\t\t\t\tINFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
\t\t\t\tINFOPLIST_KEY_UILaunchScreen_Generation = YES;
\t\t\t\tLD_RUNPATH_SEARCH_PATHS = (\"$(inherited)\", \"@executable_path/Frameworks\");
\t\t\t\tMARKETING_VERSION = 1.0;
\t\t\t\tPRODUCT_BUNDLE_IDENTIFIER = com.ghostcallai.app;
\t\t\t\tPRODUCT_NAME = \"$(TARGET_NAME)\";
\t\t\t\tSUPPORTED_PLATFORMS = \"iphoneos iphonesimulator\";
\t\t\t\tSWIFT_EMIT_LOC_STRINGS = YES;
\t\t\t\tTARGETED_DEVICE_FAMILY = 1;"""

proj_debug = "\t\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 17.0;\n\t\t\t\tSDKROOT = iphoneos;\n\t\t\t\tSWIFT_VERSION = 5.0;\n\t\t\t\tDEBUG_INFORMATION_FORMAT = dwarf;\n\t\t\t\tSWIFT_OPTIMIZATION_LEVEL = \"-Onone\";\n\t\t\t\tONLY_ACTIVE_ARCH = YES;"
proj_release = "\t\t\t\tIPHONEOS_DEPLOYMENT_TARGET = 17.0;\n\t\t\t\tSDKROOT = iphoneos;\n\t\t\t\tSWIFT_VERSION = 5.0;\n\t\t\t\tVALIDATE_PRODUCT = YES;"

L("\n/* Begin XCBuildConfiguration section */")
for cid, name, settings in [
    (DEBUG_PROJECT, "Debug", proj_debug),
    (RELEASE_PROJECT, "Release", proj_release),
    (DEBUG_TARGET, "Debug", target_cfg),
    (RELEASE_TARGET, "Release", target_cfg),
]:
    L(f"\t\t{cid} /* {name} */ = {{isa = XCBuildConfiguration; buildSettings = {{")
    L(settings)
    L("\t\t\t}; name = " + name + ";};")
L("/* End XCBuildConfiguration section */")

L("\n/* Begin XCConfigurationList section */")
L(f"\t\t{PROJECT_CONFIG_LIST} = {{isa = XCConfigurationList; buildConfigurations = ({DEBUG_PROJECT},{RELEASE_PROJECT}); defaultConfigurationIsVisible = 0; defaultConfigurationName = Release;}};")
L(f"\t\t{TARGET_CONFIG_LIST} = {{isa = XCConfigurationList; buildConfigurations = ({DEBUG_TARGET},{RELEASE_TARGET}); defaultConfigurationIsVisible = 0; defaultConfigurationName = Release;}};")
L("/* End XCConfigurationList section */")

L("\t};")
L(f"\trootObject = {PROJECT};")
L("}")

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"Generated {OUT}")
print(f"  Swift: {len(build_files)}")
print(f"  Groups: {len(groups)}")
