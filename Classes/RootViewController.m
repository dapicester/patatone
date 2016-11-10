//
//  RootViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

//
// RootViewController + iAd
// If you want to support iAd, use this class as the controller of your iAd
//

#import "RootViewController.h"

#import "MainMenuViewController.h"
#import "PatatoneLayer.h"
#import "GameConfig.h"

#import "cocos2d.h"
#import "SaveImageHelper.h"
#import "MBProgressHUD.h"


@implementation RootViewController

@synthesize backButton;
@synthesize clearButton;
@synthesize photoButton;
@synthesize changeButton;
@synthesize menu;

/// Load the cocos2d view
- (void) setupCocos2D {
	self.wantsFullScreenLayout = YES;
	EAGLView* glView = [EAGLView viewWithFrame:self.view.bounds
								   pixelFormat:kEAGLColorFormatRGB565	// kEAGLColorFormatRGBA8
								   depthFormat:0                        // GL_DEPTH_COMPONENT16_OES
						];
	[[CCDirector sharedDirector] setOpenGLView:glView];
	
	glView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view insertSubview:glView atIndex:0];
	
	[[CCDirector sharedDirector] runWithScene:[PatatoneLayer scene]];
}

- (void) viewWillAppear:(BOOL)animated {
    [self.navigationController setNavigationBarHidden:YES animated:NO];
    [super viewWillAppear:animated];
}

- (IBAction) backTapped:(id)sender { 
	[self.navigationController popViewControllerAnimated:YES];
}

- (IBAction) clearTapped:(id)sender {
	CCScene* scene = [[CCDirector sharedDirector] runningScene];
	PatatoneLayer* layer = [scene.children objectAtIndex:0];
	[layer reorderItemSet];
}
					  
- (IBAction) photoTapped:(id)sender {
#ifndef LITE_VERSION
	MBProgressHUD* hud = [MBProgressHUD showHUDAddedTo:self.view animated:YES];
	hud.labelText = @"Saving image ...";
	[SaveImageHelper saveScreenshotToPhotoAlbum];
	[MBProgressHUD hideHUDForView:self.view animated:YES];
#else
	// TODO: display message and eventually allow to buy full version
	UIAlertView* alert = [[UIAlertView alloc] initWithTitle:NSLocalizedString(@"Lite Version", @"")
													message:NSLocalizedString(@"Saving photos is available in the full version only.", @"") 
												   delegate:self 
										  cancelButtonTitle:NSLocalizedString(@"OK", @"")
										  otherButtonTitles:nil];
	[alert show];
	[alert release];
#endif
}

- (IBAction) changeTapped:(id)sender {
	[self.navigationController popViewControllerAnimated:YES];
	[self.menu changeThemeTapped:sender];
}

// Override to allow orientations other than the default portrait orientation.
- (BOOL) shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
	//
	// There are 2 ways to support auto-rotation:
	//  - The OpenGL / cocos2d way
	//     - Faster, but doesn't rotate the UIKit objects
	//  - The ViewController way
	//    - A bit slower, but the UiKit objects are placed in the right place
	//
#if GAME_AUTOROTATION==kGameAutorotationNone
	//
	// EAGLView won't be autorotated.
	// Since this method should return YES in at least 1 orientation, 
	// we return YES only in the Portrait orientation
	//
	return ( interfaceOrientation == UIInterfaceOrientationPortrait );
	
#elif GAME_AUTOROTATION==kGameAutorotationCCDirector
	//
	// EAGLView will be rotated by cocos2d
	//
	// Sample: Autorotate only in landscape mode
	//
	if( interfaceOrientation == UIInterfaceOrientationLandscapeLeft ) {
		[[CCDirector sharedDirector] setDeviceOrientation: kCCDeviceOrientationLandscapeRight];
	} else if( interfaceOrientation == UIInterfaceOrientationLandscapeRight) {
		[[CCDirector sharedDirector] setDeviceOrientation: kCCDeviceOrientationLandscapeLeft];
	}
	
	// Since this method should return YES in at least 1 orientation, 
	// we return YES only in the Portrait orientation
	return ( interfaceOrientation == UIInterfaceOrientationPortrait );
	
#elif GAME_AUTOROTATION == kGameAutorotationUIViewController
	//
	// EAGLView will be rotated by the UIViewController
	//
	// Sample: Autorotate only in landscpe mode
	//
	// return YES for the supported orientations
	//
	return ( UIInterfaceOrientationIsLandscape( interfaceOrientation ) );
	
#else
#error Unknown value in GAME_AUTOROTATION
	
#endif // GAME_AUTOROTATION
	
	// Should never happen
	return NO;
}

//
// This callback only will be called when GAME_AUTOROTATION == kGameAutorotationUIViewController
//
#if GAME_AUTOROTATION == kGameAutorotationUIViewController
- (void) willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation 
								duration:(NSTimeInterval)duration {
	//
	// Assuming that the main window has the size of the screen
	// BUG: This won't work if the EAGLView is not fullscreen
	//
	CGRect screenRect = [[UIScreen mainScreen] bounds];
	CGRect rect;
	
	if (toInterfaceOrientation == UIInterfaceOrientationPortrait 
			|| toInterfaceOrientation == UIInterfaceOrientationPortraitUpsideDown) {
		rect = screenRect;
	} else if (toInterfaceOrientation == UIInterfaceOrientationLandscapeLeft 
			|| toInterfaceOrientation == UIInterfaceOrientationLandscapeRight) {
		rect.size = CGSizeMake( screenRect.size.height, screenRect.size.width );
	}
	
	CCDirector* director = [CCDirector sharedDirector];
	EAGLView* glView = [director openGLView];
	float contentScaleFactor = [director contentScaleFactor];
	
	if (contentScaleFactor != 1) {
		rect.size.width *= contentScaleFactor;
		rect.size.height *= contentScaleFactor;
	}
	glView.frame = rect;
}
#endif // GAME_AUTOROTATION == kGameAutorotationUIViewController

- (void) didReceiveMemoryWarning {
	[super didReceiveMemoryWarning];
    
}

- (void) viewDidLoad {
    [super viewDidLoad];    
    [self setupCocos2D];
}

- (void) viewDidUnload {
    [super viewDidUnload];
    [[CCDirector sharedDirector] end];
}

- (void) dealloc {
	[backButton release];
	[clearButton release];
	[photoButton release];
    [super dealloc];
}

@end
