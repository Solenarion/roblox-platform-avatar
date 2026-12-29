local AvatarCreationService = game:GetService("AvatarCreationService")
local item = body -- the Accessory, the head MeshPart, or the body Model you're validating

local BODY_PART_MESH_NAMES = {
	Head = { "Head" },
	Torso = { "UpperTorso", "LowerTorso" },
	LeftArm = { "LeftUpperArm", "LeftLowerArm", "LeftHand" },
	RightArm = { "RightUpperArm", "RightLowerArm", "RightHand" },
	LeftLeg = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
	RightLeg = { "RightUpperLeg", "RightLowerLeg", "RightFoot" },
}

local function cloneMeshPart(meshPart: Instance?, meshName: string): Instance
	assert(meshPart and meshPart:IsA("MeshPart"), `{meshName} must be a MeshPart directly under {item:GetFullName()}`)
	local meshClone = meshPart:Clone()
	assert(meshClone, `{meshName} must be Archivable`)
	return meshClone
end

-- The Head is a clone of the head MeshPart. Every other body part is a Folder holding clones of exactly its MeshParts.
local function buildBodyPartInput(body: Instance, bodyPartName: string): Instance
	if bodyPartName == "Head" then
		return cloneMeshPart(if body:IsA("MeshPart") then body else body:FindFirstChild("Head"), "Head")
	end
	local bodyPartFolder = Instance.new("Folder")
	bodyPartFolder.Name = bodyPartName
	for _, meshName in BODY_PART_MESH_NAMES[bodyPartName] do
		cloneMeshPart(body:FindFirstChild(meshName), meshName).Parent = bodyPartFolder
	end
	return bodyPartFolder
end

local function buildFullBodyDescription(body: Instance): HumanoidDescription
	local description = Instance.new("HumanoidDescription")
	for bodyPartName in BODY_PART_MESH_NAMES do
		local bodyPartDescription = Instance.new("BodyPartDescription")
		bodyPartDescription.BodyPart = Enum.BodyPart[bodyPartName]
		bodyPartDescription.Instance = buildBodyPartInput(body, bodyPartName)
		bodyPartDescription.Parent = description
	end
	return description
end

local function describeResult(callSucceeded: boolean, passed: any, failures: { string }?): string
	if not callSucceeded then
		return "ERROR: " .. tostring(passed)
	end
	return if passed then "PASSED" else "FAILED:\n" .. table.concat(failures or {}, "\n")
end

local description = buildFullBodyDescription(item)
local result = describeResult(pcall(AvatarCreationService.ValidateUGCFullBodyAsync, AvatarCreationService, nil, description))
description:Destroy()
return result
