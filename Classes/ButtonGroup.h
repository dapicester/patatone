//
//  ButtonGroup.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/13/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>


/**
 A container for a set of buttons which are mutually exclusive selectable.
 Button contained in a ButtonGroup must be switched on/off only using the 
 'selected' property 
 */
@interface ButtonGroup : UIView {
	NSMutableArray* buttons;
}

@property (readonly) NSUInteger count;
@property (nonatomic, assign) NSUInteger selected;
@property (nonatomic, readonly) UIButton* selectedButton;
@property (nonatomic, readonly) NSEnumerator* objectEnumerator;

/// Add a button the group.
- (void) addButton:(UIButton*)button;

/// Retrieve the index of the given button.
- (NSUInteger) indexOfButton:(UIButton*)button;

/// Method called whenever a button in the group has been selected.
- (void) buttonTouched:(UIButton*)button;

@end

#pragma mark -
#pragma mark UIButton ButtonGroup category

/**
 Category adding the 'group' pseudo-property.
 */
@interface UIButton (ButtonGroup)

/// Set the group of this button.
- (void) setGroup:(ButtonGroup*)group;

@end