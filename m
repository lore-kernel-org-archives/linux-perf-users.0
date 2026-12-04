Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346466;
	b=jS+LZibpDINDD0mVLBHF872+cYV3r4QqqAhIsnqF/9UFk6zlvtjbrjaGWPHz0taKwNF/
	 yN703TDoR/jKMWvAfXQq0iIgJxzEuky/q84cE2wUkE1wG+eIK9JyFf/apzdQg+ixJwm7j
	 BzAEdHYaeBr26W4JNHRQkUyYkb21aZM/l0P1pDMyAleG1XsL7thAW2zfvR951xQj3Bb1d
	 cGv7Fs5v31aLgMLcnDXG8hmllXfIEwpzNZ+5UZnA6uGsZB+z6QMhUt+i/+KUnZqPPOYb8
	 laQeouLNWtlKZGgOMWYJqXxht5OpuB3Oy34AxlaW4wMq64pxnGu2ug25bimjixqOv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lrPR4b/sxcWEuTg2U1hV/12U3cP1ITcu03OXUhtfntg=;
	b=Tx525enRJ+0haxTo6FgazfGELfK/+T6Dx8xtdt75JrHgJhyeatGIyz+sQo2PYPLuNShI
	 1/ROWRbbKEKfRsCBv65w70GhSIm6kJI1YHyS4AQiDEvruZPpuWJ5quR6vIAawGzSMagiT
	 aHFOg9fhMYVGsk9+4ve5uZd4/c+gg35UECogNOS+oTMBo8+vZ0N2URdagcrMqU86zTIBB
	 R53dcfoBB5b2gfdTuNp+vn3sUfRZADPCnwFxvThP/kWvKtTuzQKhRWHxWAGZ1yba2bnYS
	 SWrE2lZsy+Jgyg/OSEUxIWGdPbGdz9WtHucJuUhlSupQDPjzria9SVq5h9U46VAwvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EziCAAEA;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A69606A322;
	Fri,  4 Dec 2026 01:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EziCAAEA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346465; x=1827882465;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=lrPR4b/sxcWEuTg2U1hV/12U3cP1ITcu03OXUhtfntg=;
  b=EziCAAEAHmR0jnOi1c3hfgW3gt3sMoIc02LgkJYqtEr4kRsOjAQvz0sz
   7SHYw3jVFoVlvtmT4i50FmVAv3RWJGuDv6AUjhafsziQ/Vg5uOhVI/gl9
   dBzLWNHfwXkhiE2USjgP3PTMy92lek3Bfshb4t9MqGrrTBRPB+Tzt16xv
   EnmSkmfCwxAvQVUbu2KUWVI4KiI/GAHaw3goKUQawkfXhx6ZGHyt5rf1a
   XMDEv4ELT0HEKqPsWbKAiVUI3WOd09vmMExHxF7cdsB69ZSU7Fx5EY/Dl
   X7QMEIHd/gDGf6fCYasTZ9u7tPfYOmiNGw3hLbvcAoL6wvKibcYVqjucZ
   A==;
X-CSE-ConnectionGUID: r6r1aMJGTpCg2tMI8Ux17A==
X-CSE-MsgGUID: lLGt0Ot3S9unj264uA/oXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="75160"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="75160"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:07:44 -0800
X-CSE-ConnectionGUID: HSM3OwxXQ32u6pdPv+wzmg==
X-CSE-MsgGUID: LtmhY5ZlQKuDrDrzHIPqBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14232439"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:07:41 -0800
Message-ID: <495f7167-a246-424d-8054-904c29bd7ef0@linux.intel.com>
Date: Fri, 4 Dec 2026 09:07:38 +0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] perf/core: Avoid NULL dereference in mux interval
 store
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 Dapeng Mi <dapeng1.mi@intel.com>, Zide Chen <zide.chen@intel.com>,
 Falcon Thomas <thomas.falcon@intel.com>, Xudong Hao <xudong.hao@intel.com>,
 Hanxiang Xu <xuhx@hust.edu.cn>
References: <20261102005905.2017784-1-dapeng1.mi@linux.intel.com>
 <62a74e24-153b-492d-b3bf-5b5500092085@linux.intel.com>
 <20261203170757.GQ2668804@noisy.programming.kicks-ass.net>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261203170757.GQ2668804@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/4/2026 1:07 AM, Peter Zijlstra wrote:
> On Thu, Dec 03, 2026 at 05:22:22PM +0800, Mi, Dapeng wrote:
>> Hi Peter,
>>
>> Not sure if you have bandwidth review these 2 small patches? They fix two
>> issues on perf_pmu_register()/perf_pmu_free(). Thanks.
> I think there were similar patches already committed. I'm not sure which
> bits went walk-about. Could someone check against tip/master ?

Yes, you had fixed the two issues. Please ignore these patches. Sorry for
the noise. 


