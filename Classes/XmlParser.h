//
//  ItemParser.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

@class InventoryObject;
@class InventoryTheme;
@class GDataXMLDocument;

/**
 Load information from an XML file.
 */
@interface XmlParser : NSObject {
	GDataXMLDocument* indexDoc;
}

@property (nonatomic, retain) GDataXMLDocument* indexDoc;

/// Access the shared instance.
+ (XmlParser*) sharedInstance;

/// Load the list of available characters.
- (NSArray*) characterList;

/// Load the list of available themes.
- (NSArray*) themeList;

/// Load the given theme.
- (InventoryTheme*) loadTheme:(InventoryObject*)otheme;

@end
