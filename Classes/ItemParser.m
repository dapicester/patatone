//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ItemParser.h"
#import "Inventory.h"
#import "PItem.h"
#import "GDataXMLNode.h"


@implementation ItemParser

/// Get the path to the XML file
+ (NSString*) dataFilePath {
    return [[NSBundle mainBundle] pathForResource:@"PatatoneItems" ofType:@"xml"];
}

+ (Inventory*) loadItems {
    NSString* filePath = [self dataFilePath];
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
	
	NSLog(@"doc == %@\n", doc.rootElement);
	Inventory* inventory = [[[Inventory alloc] init] autorelease];
#ifdef DEMO
	NSArray* items = [doc nodesForXPath:@"//Patatone/items/item[@demo]" error:nil];
#else
	NSArray* items = [doc nodesForXPath:@"//Patatone/items/item" error:nil];
#endif
	NSAssert(items.count > 0, @"doc is empty!");
	NSAssert(items.count == 5, @"doc contains non demo data!");
	for (GDataXMLElement* item in items) {
		NSString* name;
		NSString* sound;
		NSString* image;
		
		GDataXMLNode* aname = [item attributeForName:@"name"];
		if (aname != nil) {
			name = aname.stringValue;
		} else continue; // no name, no item!
		
		NSArray* images = [item elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		NSArray* sounds = [item elementsForName:@"sound"];
		if (sounds.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [sounds objectAtIndex:0];
			sound = first.stringValue;
		} else continue;
		
		PItem* item = [PItem itemWithImage:image sound:sound];
		[inventory.items addObject:item];
		NSLog(@"added item: %@(%@,%@)", name, image, sound);
	}
	
    [doc release];
    [xmlData release];
    return inventory;
}

@end
