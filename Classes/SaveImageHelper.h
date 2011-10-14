//
//  SaveImageHelper.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>


/**
 Helper class containing methods for saving images.
 */
@interface SaveImageHelper : NSObject 

/// Save a screenshot to the photo album.
+ (void) saveScreenshotToPhotoAlbum;

/// Save an image to the photo album.
+ (void) saveImageToPhotoAlbum:(UIImage*)image;

@end
