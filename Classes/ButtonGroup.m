//
//  ButtonGroup.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/13/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ButtonGroup.h"


@implementation ButtonGroup

- (id) init {
	if ( (self = [super init]) ) {
		buttons = [NSMutableArray new];
	}
	return self;
}

- (void) dealloc {
	[buttons release];
	[super dealloc];
}

- (void) addButton:(UIButton*)button {
	[button setGroup:self];
	[buttons addObject:button];
}

- (NSUInteger) count {
	return buttons.count;
}

- (NSEnumerator*) objectEnumerator {
	return buttons.objectEnumerator;
}

- (NSUInteger) indexOfButton:(UIButton*)button {
	return [buttons indexOfObject:button];
}

- (NSUInteger) selected {
	NSUInteger index = 0;
	for (UIButton* button in buttons) {
		if (button.selected)
			return index;
		index++;
	}
	return (NSUInteger)NSNotFound;
}

- (void) setSelected:(NSUInteger)index {
//	selected = index;
	UIButton* button = [buttons objectAtIndex:index];
	[self buttonTouched:button];
}

- (UIButton*) selectedButton {
	return [buttons objectAtIndex:self.selected];
}

- (void) buttonTouched:(UIButton*)button {
	for (UIButton* b in buttons) {
		// set all to NO but the touched one
		if ([b isEqual:button]) { 
			b.selected = YES;
		} else {
			b.selected = NO;
		}
	}
}

@end


@implementation UIButton (ButtonGroup)

- (void) setGroup:(ButtonGroup*)group {
	[self addTarget:group action:@selector(buttonTouched:) forControlEvents:UIControlEventTouchUpInside];
}

@end

