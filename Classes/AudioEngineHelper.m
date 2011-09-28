//
//  AudioEngineHelper.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "AudioEngineHelper.h"
#import "SimpleAudioEngine.h"

@implementation AudioEngineHelper

+ (void) initialize {
	[SimpleAudioEngine sharedEngine];
	NSLog(@"audio engine initialized");
}

+ (void) enableSounds {
	[SimpleAudioEngine sharedEngine].effectsVolume = 1.0;
	// TODO preload sounds in memory
	NSLog(@"sounds enabled");
}

+ (void) disableSounds {
	[SimpleAudioEngine sharedEngine].effectsVolume = 0.0;
	// TODO unload sounds from memory
	NSLog(@"sounds disabled");
}

+ (void) startBackgroundMusic {
	SimpleAudioEngine* engine = [SimpleAudioEngine sharedEngine];
	if (![engine isBackgroundMusicPlaying]) {
		NSString* file = @"music.mp3";
		[engine playBackgroundMusic:file loop:YES];
		NSLog(@"music started");
	}
}

+ (void) stopBackgroundMusic {
	SimpleAudioEngine* engine = [SimpleAudioEngine sharedEngine];
	if ([engine isBackgroundMusicPlaying]) {
		[engine stopBackgroundMusic];
		NSLog(@"music stopped");
	}
}

+ (void) setMusicVolume:(float)volume {
	[SimpleAudioEngine sharedEngine].backgroundMusicVolume = volume;
	NSLog(@"set music volume to %f", volume);
}

@end
