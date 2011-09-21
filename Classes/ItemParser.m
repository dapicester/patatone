//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ItemParser.h"
#import "Inventory.h"
#import "GDataXMLNode.h"


@implementation ItemParser

/// Get the path to the XML file
+ (NSString*) dataFilePath/*:(BOOL)forSave*/ {
    return [[NSBundle mainBundle] pathForResource:@"PatatoneItems" ofType:@"xml"];
}

+ (Inventory*) loadItems {
    NSString* filePath = [self dataFilePath/*:FALSE*/];
    NSData* xmlData = [[NSMutableData alloc] initWithContentsOfFile:filePath];
    NSError* error;
    GDataXMLDocument* doc = [[GDataXMLDocument alloc] initWithData:xmlData 
														   options:0 
															 error:&error];
    if (doc == nil) { 
		NSLog(@"doc == nil");
		// use error for details
		return nil; 
	}
	
    NSLog(@"%@", doc.rootElement);  
	
    [doc release];
    [xmlData release];
    return nil;
}

@end
