//
//  XmlParser+GDataXML.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser+GDataXML.h"

@implementation XmlParser (GDataXML)

+ (GDataXMLDocument*) loadDocument:(NSString*)filePath {
	NSLog(@"filePath = %@", filePath);
	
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
	return doc;
}

+ (NSString*) getAttribute:(NSString*)name forElement:(GDataXMLElement*)element {
	GDataXMLNode* cname = [element attributeForName:name];
	if (cname != nil) {
		return cname.stringValue;
	}
	
	return nil;
}

+ (NSString*) getValue:(NSString*)name forElement:(GDataXMLElement*)element {
	NSArray* elements = [element elementsForName:name];
	if (elements.count > 0) {
		if (elements.count > 1)
			NSLog(@"WARNING: found more than 1 element with name \"%@\"", name);
		
		GDataXMLElement* first = (GDataXMLElement*) [elements objectAtIndex:0];
		return first.stringValue;
	}
	
	return nil;
}

@end
