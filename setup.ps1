param(
    [string]$ProjectDir,
    [string]$Profile,
    [string]$Choice
)

$argsToForward = @{}
if ($PSBoundParameters.ContainsKey("ProjectDir")) { $argsToForward.ProjectDir = $ProjectDir }
if ($PSBoundParameters.ContainsKey("Profile")) { $argsToForward.Profile = $Profile }
if ($PSBoundParameters.ContainsKey("Choice")) { $argsToForward.Choice = $Choice }

& "$PSScriptRoot\install.ps1" @argsToForward
