//
//  CustomButton.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/13/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>


/**
 A customized button that can be grouped with other ones like "radio buttons".
 */
@interface CustomButton : UIButton {
}

+ (id) buttonWithFrame:(CGRect)frame andTitle:(NSString*)title;

- (id) initWithFrame:(CGRect)frame andTitle:(NSString*)title;
	

@end
