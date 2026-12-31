{
	inputs.luciole.url = "github:noctalia-dev/luciole";
	inputs.umbriel.url = "github:noctalia-dev/umbriel";
	inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
	inputs =
	{
		home-manager =
		{
		  url = "github:nix-community/home-manager";
		  inputs.nixpkgs.follows = "nixpkgs";
		};
		mangowm =
		{
			url = "github:mangowm/mango";
			inputs.nixpkgs.follows = "nixpkgs";
    	};
    	noctalia =
    	{
			url = "github:noctalia-dev/noctalia";
    		inputs.nixpkgs.follows = "nixpkgs";	
    	};
    	noctalia-greeter = {
			url = "github:noctalia-dev/noctalia-greeter";
			inputs.nixpkgs.follows = "nixpkgs";
    	};
    };

	outputs = {self, nixpkgs, home-manager, mangowm, ...} @inputs:		
	{		
		nixosConfigurations = 
		{
			nixos = nixpkgs.lib.nixosSystem
			{
				specialArgs = {inherit inputs;};
				modules = 
				[
					mangowm.nixosModules.mango
					./configuration.nix
					home-manager.nixosModules.home-manager
		    	    {
						home-manager =
		        	    {
							useGlobalPkgs = true;
							useUserPackages = true;
							extraSpecialArgs = { inherit inputs; }; #If you want access to inputs in your home.nix
							users.ratty = import ./home.nix; # replace <USERNAME> with your actual username
			       		};
					}
				];
			};
		};	
	};
}
