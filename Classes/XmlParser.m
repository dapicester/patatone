//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "Inventory.h"
#import "Item.h"
#import "GDataXMLNode.h"


@implementation XmlParser

/// Get the path to the XML file
+ (NSString*) dataFilePath {
    return [[NSBundle mainBundle] pathForResource:@"PatatoneItems" ofType:@"xml"];
}


/// Load items into inventory
+ (void) loadItemsFrom:(GDataXMLDocument*)doc to:(Inventory*)inventory {
#ifdef DEMO
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/items/item[@demo]" error:nil];
#else
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/items/item" error:nil];
#endif
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* sound;
		NSString* image;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // no name, no item!
		
		NSArray* images = [current elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		NSArray* sounds = [current elementsForName:@"sound"];
		if (sounds.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [sounds objectAtIndex:0];
			sound = first.stringValue;
		} else continue;
		
		Item* item = [Item itemWithImage:image sound:sound];
		[inventory.items addObject:item];
		NSLog(@"added item: %@(%@,%@)", name, image, sound);
	}	
}


/// Load backrounds into inventory
+ (void) loadBackgroundsFrom:(GDataXMLDocument*)doc to:(Inventory*)inventory {
#ifdef DEMO
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/backgrounds/background[@demo]" error:nil];
#else
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/backgrounds/background" error:nil];
#endif
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* image;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // no name, no item!
		
		NSArray* images = [current elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		CCSprite* background = [CCSprite spriteWithFile:image];
		[inventory.backgrounds addObject:background];
		NSLog(@"added background: %@(%@)", name, image);
	}
}

+ (Inventory*) loadData {
    NSString* filePath = [self dataFilePath];
    NSData* xmlData = [[NSMutableData alloc] initWithContentsOfFile:filePath];
    NSError* error;
    GDataXMLDocument* doc = [[GDataXMLDocument alloc] initWithData:xmlData 
														   options:0 
															 error:&error];
    if (doc == nil) { 
		NSLog(@"doc == nil");
		// use error for details
		[xmlData release];
		return nil; 
	}
	
	NSLog(@"doc == %@\n", doc.rootElement);
	
	Inventory* inventory = [[[Inventory alloc] init] autorelease];
	[self loadItemsFrom:doc to:inventory];
	NSLog(@"loaded (%d) items", inventory.items.count);
	[self loadBackgroundsFrom:doc to:inventory];
	NSLog(@"loaded (%d) backgrounds", inventory.backgrounds.count);
	
    [doc release];
    [xmlData release];
    return inventory;
}

@end
