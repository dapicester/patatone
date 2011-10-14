//
//  CustomButton.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/13/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "CustomButton.h"


@implementation CustomButton


// TODO: comportamento tipo checkbox con selected/unselected

+ (id) buttonWithFrame:(CGRect)frame andTitle:(NSString*)title {
	return [[[self alloc] initWithFrame:frame andTitle:title] autorelease];
}

- (id) initWithFrame:(CGRect)frame andTitle:(NSString*)title {
	if ( (self = [super initWithFrame:frame]) ) {
		[self setTitle:title 
			  forState:UIControlStateNormal];		// Will be used for all states
		[self setTitle:@"Not Available" 
			  forState:UIControlStateDisabled];
		
		[self setTitleColor:[UIColor colorWithRed:0 green:0 blue:0 alpha:1] 
				   forState:UIControlStateNormal];
		[self setTitleColor:[UIColor colorWithRed:1 green:0 blue:0 alpha:1] 
				   forState:UIControlStateSelected];
		
		// TODO: per convenzione useremo [file]-[state].png
		//       con state = {normal, selected, disabled}
		NSString* image = [NSString stringWithFormat:@"%@-small.png",title];
		
		// Create images for button
		//UIImage* normalImage = [UIImage imageNamed:@"ToggleButtonNormal.png"];
		//UIImage* downImage = [UIImage imageNamed: @"ToggleButtonDown.png"];
		//UIImage* selectedImage = [UIImage imageNamed: @"ToggleButtonSelected.png"];
		
		[self setBackgroundImage:[UIImage imageNamed:image] 
						forState:UIControlStateNormal];
		//[self setBackgroundImage: downImage forState: UIControlStateHighlighted];
		//[self setBackgroundImage: selectedImage forState: UIControlStateSelected];
	}
	return self;
}


@end
