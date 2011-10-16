//
//  SettingsViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/28/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "SettingsViewController.h"
#import "AudioEngineHelper.h"
#import "ListPickerController.h"

@implementation SettingsViewController

@synthesize soundSwitch;
@synthesize musicSwitch;
@synthesize volumeSlider;
@synthesize languageButton;
@synthesize listPicker;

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
		volumeSlider.value = [AudioEngineHelper musicVolume];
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

- (IBAction) languageTapped:(id)sender {
	[listPicker showFromRect:languageButton.frame inView:self.view animated:YES];
}

- (void) changeLanguage:(NSString*)language {
#ifdef LITE_VERSION
	// TODO: display message and eventually allow to buy full version
	UIAlertView* alert = [[UIAlertView alloc] initWithTitle:NSLocalizedString(@"Lite Version", @"")
													message:NSLocalizedString(@"Languages are available in the full version only.", @"") 
												   delegate:self 
										  cancelButtonTitle:NSLocalizedString(@"OK", @"")
										  otherButtonTitles:nil];
	[alert show];
	[alert release];
#else
	NSLog(@"TODO: change language to %@", language);
	[languageButton setTitle:language forState:UIControlStateNormal];
#endif
}
- (void) itemSelected:(NSString*)selected {
	[self.listPicker dismissAnimated:YES];
	[self changeLanguage:selected];
}

- (void) viewWillAppear:(BOOL)animated {
	[super viewWillAppear:animated];
	
	volumeSlider.value = [AudioEngineHelper musicVolume];
	if (listPicker == nil) {
		self.listPicker = [[[ListPickerController alloc] initWithStyle:UITableViewStylePlain] autorelease];
		listPicker.delegate = self;
		// TODO: set list from XML 
		NSArray* languages = [NSArray arrayWithObjects:@"ingrish",@"chinise",@"ittallian",nil];
		listPicker.items = languages;
		// TODO: select the first
		[languageButton setTitle:[listPicker.items objectAtIndex:0] forState:UIControlStateNormal];
	}
}

- (void)dealloc {
	[soundSwitch release];
	[musicSwitch release];
	[volumeSlider release];
	[listPicker release];
	[super dealloc];
}

@end
