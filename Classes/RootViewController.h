//
//  RootViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>


@class MainMenuViewController;

/**
 The cocos2d controller.
 */
@interface RootViewController : UIViewController {
	IBOutlet UIButton* backButton;
	IBOutlet UIButton* clearButton;
	IBOutlet UIButton* photoButton;
	IBOutlet UIButton* changeButton;
	MainMenuViewController* menu;
}

@property (nonatomic, retain) UIButton* backButton;
@property (nonatomic, retain) UIButton* clearButton;
@property (nonatomic, retain) UIButton* photoButton;
@property (nonatomic, retain) UIButton* changeButton;
@property (nonatomic, assign) MainMenuViewController* menu;

/// Action performed on tapping the "Back" button.
- (IBAction) backTapped:(id)sender;

/// Action performed on tapping the "Clear" button.
- (IBAction) clearTapped:(id)sender;

/// Action performed on tapping the "Photo" button.
- (IBAction) photoTapped:(id)sender;

/// Action performed on tapping the "Change" button.
- (IBAction) changeTapped:(id)sender;

@end
