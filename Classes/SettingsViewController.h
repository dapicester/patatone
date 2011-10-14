//
//  SettingsViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/28/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "MenuViewController.h"


@interface SettingsViewController : MenuViewController {
	IBOutlet UISwitch* soundSwitch;
	IBOutlet UISwitch* musicSwitch;
	IBOutlet UISlider* volumeSlider;
}

@property (nonatomic, retain) UISwitch* soundSwitch;
@property (nonatomic, retain) UISwitch* musicSwitch;
@property (nonatomic, retain) UISlider* volumeSlider;

- (IBAction) toggleSound:(id)sender;
- (IBAction) toggleMusic:(id)sender;
- (IBAction) setVolume:(id)sender;

@end
