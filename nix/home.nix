{inputs, ... }:
{
	programs.yazi.enable = true;
	programs.noctalia.enable = true;
	programs.luciole.enable = true;
	
	imports = [
	  inputs.noctalia.homeModules.default
	  inputs.umbriel.homeModules.default
	  inputs.luciole.homeModules.default
	];
	home.stateVersion = "26.11";
}
