//
//  SaveImageHelper.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "SaveImageHelper.h"
#import "AWScreenshot.h"

@implementation SaveImageHelper

+ (void) image:(UIImage*)image didFinishSavingWithError:(NSError*)error contextInfo:(void*)contextInfo {
	UIAlertView* alert;
	
	if (error) { // unable to save the image  
		alert = [[UIAlertView alloc] initWithTitle:@"Error"
										   message:@"Unable to save image to Photo Album."
										  delegate:self 
								 cancelButtonTitle:@"OK"
								 otherButtonTitles:nil];
	} else { // everything ok
		alert = [[UIAlertView alloc] initWithTitle:@"Success"
										   message:@"Image saved to Photo Album."
										  delegate:self 
								 cancelButtonTitle:@"OK"
								 otherButtonTitles:nil];
	}
	[alert show];
	[alert release];
}

+ (void) saveImageToPhotoAlbum:(UIImage*)image {
	UIImageWriteToSavedPhotosAlbum(image, self, @selector(image:didFinishSavingWithError:contextInfo:), nil);
}

+ (void) saveImageToDocuments:(UIImage*)image {
	//NSArray* paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
	//NSString* savepath = [[paths objectAtIndex:0] stringByAppendingPathComponent:@"Documents/Patatone.png"];
	NSString* path = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents/Patatone"];
	// TODO filename with timestamp
	NSString* filename = [path stringByAppendingString:@"Patatone.png"];
	BOOL result = [UIImagePNGRepresentation(image) writeToFile:filename atomically:YES];
	[self image:image didFinishSavingWithError:(result ? nil : [[NSError new] autorelease]) contextInfo:nil];
	/*
	 // Let's check to see if files were successfully written...
	 
	 // Create file manager
	 NSError *error;
	 NSFileManager *fileMgr = [NSFileManager defaultManager];
	 
	 // Point to Document directory
	 NSString *documentsDirectory = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents"];
	 
	 // Write out the contents of home directory to console
	 NSLog(@"Documents directory: %@", [fileMgr contentsOfDirectoryAtPath:documentsDirectory error:&error]);
	 */
}	

+ (void) saveScreenshot {
	UIImage* screenshot = [AWScreenshot takeAsImage];
	
	//CGSize size = CGSizeMake(640, 480);
	//UIImage* screenshot = [AWScreenshot takeAsImageWithDisplaySize:size andWinSize:size];
	
	[self saveImageToPhotoAlbum:screenshot];
}

@end
