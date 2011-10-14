//
//  AudioEngineHelper.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "AudioEngineHelper.h"

#import "SimpleAudioEngine.h"


static const float MAX_VOLUME = 1.0;
static const float MIDDLE_VOLUME = 0.5;
static const float MIN_VOLUME = 0.0;

@implementation AudioEngineHelper

+ (void) initialize {
	[SimpleAudioEngine sharedEngine];
	NSLog(@"audio engine initialized");
}

+ (void) enableSounds {
	[SimpleAudioEngine sharedEngine].effectsVolume = MAX_VOLUME;
	// TODO preload sounds in memory
	NSLog(@"sounds enabled");
}

+ (void) disableSounds {
	[SimpleAudioEngine sharedEngine].effectsVolume = MIN_VOLUME;
	// TODO unload sounds from memory
	NSLog(@"sounds disabled");
}

+ (void) startBackgroundMusic {
	SimpleAudioEngine* engine = [SimpleAudioEngine sharedEngine];
	if (![engine isBackgroundMusicPlaying]) {
		engine.backgroundMusicVolume = MIDDLE_VOLUME;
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

+ (float) musicVolume {
	return [SimpleAudioEngine sharedEngine].backgroundMusicVolume;
}

@end
