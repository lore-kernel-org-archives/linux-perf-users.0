Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841092;
	b=Max/z27a6U8X/FqyKfNYwblbJwuR7greRHAzB4S43Ek0Wtzvl2CSbmpyu8ShxQ5bg/6W
	 +Ije4gsJXACkqnZGleNbE1z6TnrWbx3HO1fP4YKh8c9qMGDi1hnslHoiZLJWieh8vbKq3
	 YQO2TmQCAIguko4M6v1NmeZkfCwJF8Ti5gP2mte7bHZqwKJ6pGAi0FN0N21C0jk5RjMhU
	 JzcoSdF7gXKzrgfT0TXFnemN0o84sYmVT8BhNksbuOXJ6JRD7oN4gT/k81PMyPrT7Eyef
	 b5pUpIU2JuJDaP1LyUvx1ndTWPaaZz+Q5pTe2xj/ZJ/F5uSt9bcTKHfutE/6QKlGn8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J600rJ0ZeKJtmY/kJn8iC12zEbyi8XlmEL0sBncdd84=;
	b=o3UjyPJX4XqEytY5zbWvpfBKnWu8iDgrIcctHqGubTyp6UfsiqcEfmcyHw24ObHVPniC
	 U7Q103FDvR7JLZdKrNlKBaV62tPM6NjKjvSekpMF5wq1JQJKCHECRRmWNhSU8mdVURf+C
	 Y8jTpHlpYOtdHVjhiqbQo5qKJOAmCqydMaXNp4d2dVu8JjrzdwpkUZ7cWTZXhwxeamxSl
	 AvzhW8Q/69MJbAgasnS6eopVujn/yp5sOMD2lHstDrH2V/lIi8fya2s/te1/5S1QhcYgA
	 jmEJE0057+5+P8ROtnHOQEr2/Uc4ZZEc+I+SaMiqSPyQ09VHHLKvQkxQexS0VhFtNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lp2VPRPB;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1EA606A334;
	Mon, 21 Dec 2026 08:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lp2VPRPB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797841093; x=1829377093;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dmQ39ftHoPXaueX3fH1tleTUZE//Yg/7sxZ+tW24Fkw=;
  b=lp2VPRPBf0WSVXgf9t0BLSxFsp3kg3d3MySqn68ke4CIk/Ik/jiE3N8t
   iXYij4Znkh6DwYECh4e2N830mfWe51IfiXKtWosO5W85K2vNUjf0j4TNJ
   aJrrio6xwVbj/yUGP9CNoGjfPn5gPE1QeQz49+CbOuUtCgnSncl6/rF1h
   qqHz3y9y1BgRA04t5616aNQ0O/TO+vNcS/UCAVqIkyItsJt3+LV+2KZAc
   nGrVtWFmkJouDP5mPvy6Zj5s46kDO6/lUM3IgwivoF58XaGUlDNp2aNkY
   4YCDogHqzbUOmaFlofLOIo5Uh/tk7bEqDW0xrFGqPWP2CS5eLiNecCF0e
   g==;
X-CSE-ConnectionGUID: 4k9hCDOXR3mheoZHGbPdgQ==
X-CSE-MsgGUID: E9j6xxP6RCmmwFgD0sZz1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="944842"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="944842"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:18:12 -0800
X-CSE-ConnectionGUID: BNbUJDzbSnKjZz1uuugiFA==
X-CSE-MsgGUID: EaZ5W76XTE2JmjOuyEnrIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20318682"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 00:18:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYaq-000000000MJ-3fJS;
	Mon, 21 Dec 2026 08:18:04 +0000
Date: Mon, 21 Dec 2026 09:17:53 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Sasha Levin <sashal@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig
 as part of "make all"
Message-ID: <20261221091128.mQKBQFea-lkp@intel.com>
References: <20261220024640.1480089-10-sashal@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220024640.1480089-10-sashal@kernel.org>

Hi Sasha,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Sasha-Levin/selftests-lib-mk-define-LINK-c-COMPILE-S-and-LINK-S-when-make-has-none/20261219-214632
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261220024640.1480089-10-sashal%40kernel.org
patch subject: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig as part of "make all"
config: um-randconfig-r2302-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221091128.mQKBQFea-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221091128.mQKBQFea-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221091128.mQKBQFea-lkp@intel.com/

All warnings (new ones prefixed by >>):

   ffs-test.c: In function 'descs_to_legacy':
>> ffs-test.c:235:40: warning: taking address of packed member of 'struct <anonymous>' may result in an unaligned pointer value [-Waddress-of-packed-member]
     235 |                 const __le32 *counts = in->counts;
         |                                        ^~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
