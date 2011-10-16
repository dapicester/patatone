//
//  SettingsViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/28/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "MenuViewController.h"
#import "ListPickerDelegate.h"


@class ListPickerController;

@interface SettingsViewController : MenuViewController <ListPickerDelegate> {
	IBOutlet UISwitch* soundSwitch;
	IBOutlet UISwitch* musicSwitch;
	IBOutlet UISlider* volumeSlider;
	IBOutlet UIButton* languageButton;
	ListPickerController* listPicker;
}

@property (nonatomic, retain) UISwitch* soundSwitch;
@property (nonatomic, retain) UISwitch* musicSwitch;
@property (nonatomic, retain) UISlider* volumeSlider;
@property (nonatomic, retain) UIButton* languageButton;
@property (nonatomic, retain) ListPickerController* listPicker;

- (IBAction) toggleSound:(id)sender;
- (IBAction) toggleMusic:(id)sender;
- (IBAction) setVolume:(id)sender;
- (IBAction) languageTapped:(id)sender;

@end
