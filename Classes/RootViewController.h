//
//  RootViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>


@interface RootViewController : UIViewController {
	IBOutlet UIButton* backButton;
}
@property (nonatomic, retain) UIButton* backButton;

- (IBAction) backTapped:(id)sender;

@end
