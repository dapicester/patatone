//
//  ButtonGroupTestCase.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/14/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//


#import <Foundation/Foundation.h>
#import <SenTestingKit/SenTestingKit.h>

#import "ButtonGroup.h"


@interface ButtonGroupTestCase : SenTestCase {
	ButtonGroup* group;
}
@end


@implementation ButtonGroupTestCase

- (void) setUp {
	group = [[ButtonGroup new] autorelease];
}

- (void) testAddCount {
	STAssertEquals((NSUInteger)0, group.count, nil);
	
	for (NSUInteger i = 0; i < 3; i++) {
		UIButton* button = [UIButton buttonWithType:UIButtonTypeCustom];
		[group addButton:button];
		STAssertEquals(i+1, group.count, nil);
	}
}

- (void) testSelected {
	UIButton* b1 = [UIButton buttonWithType:UIButtonTypeCustom];
	UIButton* b2 = [UIButton buttonWithType:UIButtonTypeCustom];
	
	STAssertEquals((NSUInteger)NSNotFound, group.selected, nil);
	
	[group addButton:b1];
	[group addButton:b2];
	
	STAssertEquals((NSUInteger)NSNotFound, group.selected, nil);
	
	group.selected = 0;
	STAssertEquals((NSUInteger)0, group.selected, nil);
	STAssertEquals(b1, group.selectedButton, nil);
	
	group.selected = 1;
	STAssertEquals((NSUInteger)1, group.selected, nil); // FIXME
	STAssertEquals(b2, group.selectedButton, nil);
}

- (void) testEnumerator {
	for (NSUInteger i = 0; i < 3; i++) {
		UIButton* button = [UIButton buttonWithType:UIButtonTypeCustom];
		[group addButton:button];
	}
	
	for (id button in group.objectEnumerator);
}

- (void) testIndexOfButton {
	UIButton* b1 = [UIButton buttonWithType:UIButtonTypeCustom];
	UIButton* b2 = [UIButton buttonWithType:UIButtonTypeCustom];
	UIButton* b3 = [UIButton buttonWithType:UIButtonTypeCustom];
	UIButton* b4 = [UIButton buttonWithType:UIButtonTypeCustom];
	
	[group addButton:b1];
	[group addButton:b2];
	[group addButton:b3];
	
	STAssertEquals((NSUInteger)0, [group indexOfButton:b1], nil);
	STAssertEquals((NSUInteger)1, [group indexOfButton:b2], nil);
	STAssertEquals((NSUInteger)2, [group indexOfButton:b3], nil);
	STAssertEquals((NSUInteger)NSNotFound, [group indexOfButton:b4], nil);
}

@end
