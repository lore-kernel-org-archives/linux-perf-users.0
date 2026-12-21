Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869409;
	b=AqWTwWgwEG9m8iAGFpDty38NsGzoHC4Cjp+DasDg1u8/AZ6MgO52O6VTk+gJllHmV32n
	 JO3OC6nHsUOBa+nI1RauO2A21+XUxiDET4BNy0P4Sad6qoCWRapvAyqBFyEiimoZDW51N
	 AxdMyuYIjmwQaGSVcgq3gfoslIGIGBUqUwdjKJKHcCQW2zBmY7lPfxETbLHcJvySATyhM
	 +8bQexTJhAmcViX+1EAA95idulSRP1Uzo8PgKOvtGEmzMkt6/nJLF9sSgQT6B9VCIExha
	 ze+8vfp1CDslHtmhikvCltTaHvRrU+QLrP0CCtxbNASpsmXTNTUckRb6qhs1lvDCtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6kqDgIhiyL5ULpeR4Hihy+mMGgLpshJbNlyMbZiHlOY=;
	b=SL5Hc70hehcotPu1Bhc1HnOInn3OcRC9xwnopRAt+RP4r5vngrFYLjsJqcpPTwn/RqUF
	 6Ojw5pOxMM8mMEtLh0N0aSvs3vSRNUl6ck4nI/JK5MEPJO7H9Y76d8cVxe96aNAEqt7m6
	 IfPlgkE+7K1sBAFlcsi46q2qWkEqvZhJj0qOul1H385Y0PR0M1C/2HP58iQujbFUzcUax
	 9GM2qyYrhC2v9DY6Ex7oodyalfEdxuQ5ZDCFdg9X+hAplptBAzkOBsrcWqBN7RlZT9S//
	 x4yndazjxN3idsKCDtDi8DUeo7okph6MUMFD+Op8gqMxnuR4SYy457G8U79zuSX9SpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZ0LaAuQ;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792F8606A334;
	Mon, 21 Dec 2026 16:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 792F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZ0LaAuQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797869407; x=1829405407;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6kqDgIhiyL5ULpeR4Hihy+mMGgLpshJbNlyMbZiHlOY=;
  b=PZ0LaAuQrynjRY7g59jckeXb5wWEr/nftLCJVwSWsdQhiO3alK4rl+Vd
   zkOPMnuNzjz07WFabH3Ez2QiF7GbJb6KaFNaoe+DRgVwNBQLeQUWRfuQr
   8mJu8cIeyJksCLlBBrzIMF/VDwxP+PCYTjyvCzVHe2JnjK60hXJdDnRy8
   vmXicPzkV7mwK+/6hxAlr1qdI/wqvlsEnOA8LfPszwryt0O1Gpg5a/2MF
   DcEq9ZLGEG/LlAsm5yNaL3LPjq5JbTmpunzZCYk16ovOANWF/6l2Fggri
   mwUbMDgUVVTXqywxyKjp2CBVbAglPF1GZ3q1QT0QHQzAOIQGQzcCfKoRK
   w==;
X-CSE-ConnectionGUID: powj/skLS6iI0yoHcjzG0A==
X-CSE-MsgGUID: hJxMw2RfQJei5FuQ+0NWUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6896875"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6896875"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:10:06 -0800
X-CSE-ConnectionGUID: yGDpbq1YQuiqM4liYuugVA==
X-CSE-MsgGUID: Gy1EJPuWRuSkTZvEYxZjwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18863578"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 21 Dec 2026 08:10:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xffxX-000000000RD-0QOC;
	Mon, 21 Dec 2026 16:09:59 +0000
Date: Mon, 21 Dec 2026 17:09:40 +0100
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
Message-ID: <20261221170532.V1QeQtzu-lkp@intel.com>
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
config: x86_64-randconfig-r2109-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221170532.V1QeQtzu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221170532.V1QeQtzu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221170532.V1QeQtzu-lkp@intel.com/

All warnings (new ones prefixed by >>):

   coredump_worker_test.c: In function 'find_thread':
>> coredump_worker_test.c:241:61: warning: '%s' directive output may be truncated writing up to 255 bytes into a region of size between 41 and 51 [-Wformat-truncation=]
     241 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/comm", pid, de->d_name);
         |                                                             ^~
   coredump_worker_test.c:241:17: note: 'snprintf' output between 19 and 284 bytes into a destination of size 64
     241 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/comm", pid, de->d_name);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   coredump_worker_test.c: In function 'log_threads':
   coredump_worker_test.c:317:61: warning: '%s' directive output may be truncated writing up to 255 bytes into a region of size between 41 and 51 [-Wformat-truncation=]
     317 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/status", pid, de->d_name);
         |                                                             ^~
   coredump_worker_test.c:317:17: note: 'snprintf' output between 21 and 286 bytes into a destination of size 64
     317 |                 snprintf(path, sizeof(path), "/proc/%d/task/%s/status", pid, de->d_name);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
