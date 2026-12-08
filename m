Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690065;
	b=3fso/0W1okaFjEbZhBd2Gunvl5lCCVU1njP7SwbtWzRZ+mPD17d7m9DoN2EH/DT66CA6
	 iyuJ4UU7ueLkJ4ImznvXA8FoTT4Ztwg5BbhficT2Y1H4NJPnKMRQjwP03PmjIVOk16Hfg
	 WlBnFybtgH+V+bAcDmhGYqwIaG1nfhRRFge7oMu/Sf7zHf1kvPVkTrTQAwW5/Zxb7FKpe
	 gYPx0s2vBw5qdlHhoNFwupPtlut/h0LrG8j93XDBM2PQAX9poCxvs3O9Wu6oLDnikg6QS
	 uPxpTmtOfwy7MweBUvwu7H+99Q2hpCQQNJfqzKLzW2YiX8saexdYbq5XlZc+p/Om5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690065;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nKeku0T7cw88jPKlK1HDpzazEfQK6RmgCJw/MKEpR9c=;
	b=CIMMhp0FSvjq7jeqC+Pd7NqDgP7ILqg/krxTQQ/Afiszeti54RZA9S7N3OBUJpa+TkEh
	 p0DJaV4aBlR/Ia0kDyr2l4bDMaixfGOY8SRHNcfSRuSloUGzHJPGfBerEXfxrAJYSEojA
	 Rbnndetrf35bEmjKD1O50Sfl9RzNXIl2R9BK7KTddMo0VLLQY/ksUkDS1UqoUQRYRRtB4
	 6WWmztz/UrlqOyZORbYzDek9piI+iAIpnB5MbF8gj4IjU5N53k+znZJNSqFT+lTi8dnPF
	 afE9FPwxRegqCiJbf865IN+rp1HfnLkXNsGv0RvxnveDvjdEXEttN0jJGWU9TPpJH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3ZHXjVY;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F63606A691;
	Tue,  8 Dec 2026 00:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F63606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q3ZHXjVY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796690065; x=1828226065;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=nKeku0T7cw88jPKlK1HDpzazEfQK6RmgCJw/MKEpR9c=;
  b=Q3ZHXjVYTzbsFllM/EeVh8xXAth1YLf3ez5f6j6XMY82qNOeH2s8BJ2W
   35/DM7snH7hVydMBhRXrrjH1Yc9waRne7q7W216eiMZQPKudk75Tnf5y7
   o84HgFJ/iCf1rB6iGeXmM07KuUmVu9pqiq2OKIka8QGgtw5fijnDa9nAp
   JUTkYUhXawn6vZLzabRDzG5OKElvtIgRm/2i7UDHeEpj0PKiULzv5N5zc
   2HMvrIL3yC1GlUu2bFAEIce28NFt7AMCxP1sYK2Ys6eXDg2OjGljWgBZ3
   YlHIkW+ZfLbrjmEj+YwuUMeqHRzfkq362xXBsWO3nq1DtzR/EXYXnUdM1
   g==;
X-CSE-ConnectionGUID: YsgfexnESheXbmtmDR5PpQ==
X-CSE-MsgGUID: OyPXD+eiSU2VAncmVFg1ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5525750"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5525750"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:34:23 -0800
X-CSE-ConnectionGUID: inmhiJ6ZR9m5Wd44W9PBhQ==
X-CSE-MsgGUID: axcSjzlmQXGK4qmUHQFTSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14634502"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:34:19 -0800
Message-ID: <65b360c3-32f4-4c91-9d8c-b3b658943acc@linux.intel.com>
Date: Tue, 8 Dec 2026 08:34:17 +0800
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
Subject: Re: [PATCH v5 0/8] perf/x86: Handle overflows of counters stopped by
 a throttle
To: Oancea Catalin <john3@mailbox.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Kan Liang <kan.liang@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 shicenci@gmail.com, Ravi Bangoria <ravi.bangoria@amd.com>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261207120612.GO2668564@noisy.programming.kicks-ass.net>
 <3e78efc4-0732-4532-943c-34d92e66a003@linux.intel.com>
 <20261207140712.GQ2668564@noisy.programming.kicks-ass.net>
 <20261207143635.66342-1-john3@mailbox.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261207143635.66342-1-john3@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/7/2026 10:36 PM, Oancea Catalin wrote:
> On Mon, Dec 07, 2026 at 03:07:12PM +0100, Peter Zijlstra wrote:
>> Right; the only way to close that hole is to add a notifier/callback
>> list to the end of every PMI handler. Which means touching every single
>> driver again.
> I think the core can close it: stop the event which reached the limit
> right in the overflow path, as before 9734e25fbf5a, and leave only the
> rest of its group to the irq_work.

I ever considered this solution as well. It indeed eliminates the race
between NMI and IRQ, but it introduces new issues. All events in a group
should be started or stopped at the same time, otherwise the count of 
group events would become inconsistent, e.g., you would see different count
values on the event group "{cycles,cycles}:S", this is what the commit
9734e25fbf5a wants to fix.

Thanks.


>
> Tried on 7.4-rc6 in a KVM guest (Ryzen 9 7945HX) with a group of two
> kernel events next to a single one. Your sketch as it is ends in a
> soft lockup with periods of 1000 and 500, as Dapeng expected. With the
> event itself stopped at once it runs with a period of 1: 637 throttles
> of the group in 8 seconds (mainline: 611), and no "inactive PMCs"
> warning.
>
> Two more things: the irq_work has to count the throttle again, because
> a tick in between uses up perf_throttled_count. And the other events of
> the group count on until the irq_work runs.
>
> I am testing a v6 built that way, three patches and no driver change.
>
> Thanks,
> Catalin
