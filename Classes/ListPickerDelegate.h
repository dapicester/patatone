//
//  ListPickerDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/15/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

@class ListPicker;

@protocol ListPickerDelegate
- (void) itemSelected:(NSString*)selected;
@end
