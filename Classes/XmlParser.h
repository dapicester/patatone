//
//  ItemParser.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Theme;

/**
 Load the available themes from the XML file 
 and store them into an Inventory class.
 */
@interface XmlParser : NSObject 

/// Load the list of available themes.
+ (NSArray*) loadThemeList;

/// Load the given theme.
+ (Theme*) loadTheme:(NSString*)name;

@end
