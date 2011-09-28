    //
//  SettingsViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/28/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "SettingsViewController.h"
#import "AudioEngineHelper.h"

@implementation SettingsViewController

@synthesize soundSwitch;
@synthesize musicSwitch;
@synthesize volumeSlider;

- (IBAction) toggleSound:(id)sender {
	if (soundSwitch.on) {
		NSLog(@"turning on sound ...");
		[AudioEngineHelper enableSounds];
	} else {
		NSLog(@"turning off sound ...");
		[AudioEngineHelper disableSounds];
	}
}

- (IBAction) toggleMusic:(id)sender {
	if (musicSwitch.on) {
		NSLog(@"turning on music ...");
		[AudioEngineHelper startBackgroundMusic];
		volumeSlider.enabled = YES;
	} else {
		NSLog(@"turning off music ...");
		[AudioEngineHelper stopBackgroundMusic];
		volumeSlider.enabled = NO;
	}
}

- (IBAction) setVolume:(id)sender {
	float value = volumeSlider.value;
	[AudioEngineHelper setMusicVolume:value];
}

- (void) viewWillAppear:(BOOL)animated {
	// TODO: hide navigation bar and use touch gesture to come back the main menu
	[self.navigationController setNavigationBarHidden:NO animated:animated];
	[super viewWillAppear:animated];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return UIInterfaceOrientationIsLandscape(interfaceOrientation);
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

- (void)viewDidUnload {
    [super viewDidUnload];
}

- (void)dealloc {
	[soundSwitch release];
	self.soundSwitch = nil;
	[musicSwitch release];
	self.musicSwitch = nil;
	[volumeSlider release];
	self.volumeSlider = nil;
    [super dealloc];
}

@end
