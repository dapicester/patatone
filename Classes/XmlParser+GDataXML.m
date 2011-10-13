//
//  XmlParser+GDataXML.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser+GDataXML.h"


@implementation XmlParser (GDataXML)


/// Get the path to the XML theme file.
+ (NSString*) xmlFilePath:(NSString*)fileName {
	//NSLog(@"fileName = %@", fileName);
	return [[NSBundle bundleForClass:[self class]] pathForResource:fileName ofType:@"xml"];
}


+ (GDataXMLDocument*) loadDocument:(NSString*)fileName {
	NSString* filePath = [self xmlFilePath:fileName];
	//NSLog(@"filePath = %@", filePath);
	
	NSData* xmlData = [[NSMutableData alloc] initWithContentsOfFile:filePath];
    NSError* error;
    GDataXMLDocument* doc = [[GDataXMLDocument alloc] initWithData:xmlData 
														   options:0 
															 error:&error];
    if (doc == nil) { 
		NSLog(@"XmlParser: doc == nil");
		// use error for details
		[xmlData release];
		return nil; 
	}
	
	//NSLog(@"doc == %@\n", doc.rootElement);
	[xmlData release];
	return doc;
}


- (NSString*) getElementValueForXPath:(NSString*)xpath withElement:(GDataXMLElement*)element {
	GDataXMLElement* e = [self getElementForXPath:xpath withElement:element];
	if (e != nil)
		return e.stringValue;
	return nil;
}


- (GDataXMLElement*) getElementForXPath:(NSString*)xpath withElement:(GDataXMLElement*)element {
	NSArray* elements = [element nodesForXPath:xpath error:nil];
	if (elements.count > 0) {
		if (elements.count > 1)
			NSLog(@"XmlParser: WARNING: found more than 1 element at path \"%@\"", xpath);
		
		GDataXMLElement* first = (GDataXMLElement*) [elements objectAtIndex:0];
		return first;
	}
	
	return nil;
}


- (NSString*) getElementValue:(NSString*)name withElement:(GDataXMLElement*)element {
	GDataXMLElement* e = [self getElement:name withElement:element];
	if (e != nil)
		return e.stringValue;
	return nil;
}


- (GDataXMLElement*) getElement:(NSString*)name withElement:(GDataXMLElement*)element {
	NSArray* elements = [element elementsForName:name];
	if (elements.count > 0) {
		if (elements.count > 1)
			NSLog(@"XmlParser: WARNING: found more than 1 element with name \"%@\"", name);
		
		GDataXMLElement* first = (GDataXMLElement*) [elements objectAtIndex:0];
		return first;
	}
	
	return nil;	
}


- (NSString*) getAttribute:(NSString*)name withElement:(GDataXMLElement*)element {
	GDataXMLNode* cname = [element attributeForName:name];
	if (cname != nil) {
		return cname.stringValue;
	}
	
	return nil;
}


@end
