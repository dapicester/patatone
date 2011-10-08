//
//  RootViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>

/**
 The cocos2d controller.
 */
@interface RootViewController : UIViewController {
	IBOutlet UIButton* backButton;
	IBOutlet UIButton* clearButton;
	IBOutlet UIButton* photoButton;
}

@property (nonatomic, retain) UIButton* backButton;
@property (nonatomic, retain) UIButton* clearButton;
@property (nonatomic, retain) UIButton* photoButton;

/// Action performed on tapping the "Back" button.
- (IBAction) backTapped:(id)sender;

/// Action performed on tapping the "Clear" button.
- (IBAction) clearTapped:(id)sender;

/// Action performed on tapping the "Make Photo" button.
- (IBAction) photoTapped:(id)sender;

@end
