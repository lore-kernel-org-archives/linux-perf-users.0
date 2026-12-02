Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204214;
	b=e4m0l6JmdoonKpEuusbukrR57tYelQOfHvpz/eydkw7k9gdqAlY39niTxuxgxJXGHdPz
	 oKwjJn4vBkK9F4xYaXIuBagss/Ry5FpwBK8zoaf0R0Yqetb+odjyHfo+LzobpGFk+cAqn
	 7WAWnIj9thJblrMs70u1/4/uUA7ypIVxIAOOSGc2dQUu12J1Y2MHeUfzW8pzTY6sJPwFn
	 zYHQIwv33L8e8/+TiHV6CyW1umGS0aiHkUyDW+zH1vY/8W/kQkkbYI9NqVVenZAtvIm/8
	 PUKeNNw3g5bN1WP5Ge3GM/cY2LLLbdLK422+/6h2zyNiPEca6ELdwJ0bjm0+o7N4TQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pk0i8u7VHe3bgkWyqaWH90YyKwELsm3H+sJ5HTQpJp8=;
	b=xmyv4/Mx9SBc2vndI5Kk2GIAScntxkrWIkhXCb3wVvAh+LUQxR/z35G3vZ4esEw52RUF
	 2TBGx91c4J0VvEyIOFuhWWnRv8KmcfwEJKfH1c62S4ddJIxZDTZKtTApqTzYnfpJTLFWJ
	 wVDabnsgWRH0XjYbvoxCUn+bWDb4gX/MczxaJO9pqh+LacKDZ0kcs3t3EDJ7G3zmw290r
	 EY3IhfEYPrwbiWuR31xZ2tpL74CnWuVE89GksAjJiE1XyoZoYGafkd1Yd5y1fYV6+Iq3W
	 gcEfAVndR99Juyr6rgPOZZf0mCfhjgtS2+GH3Wxz1s6/CdVW/o30+ZbLnhOT5a3DIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MVkHvhE4;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52136606A323;
	Wed,  2 Dec 2026 09:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52136606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MVkHvhE4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796204214; x=1827740214;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=pk0i8u7VHe3bgkWyqaWH90YyKwELsm3H+sJ5HTQpJp8=;
  b=MVkHvhE4AhUFuxtO9xGTtz9X8c1y0yfmJZHSFRSXiVbJqrXEHwK0WGlJ
   FmnP3husUosc+FIpm44kkj9To8kns7TC8xSh1hm+Iwt6Voti8tb1QsIwc
   jrYtJ0nEFB81y04YEqtamcpHB2XBqmWJu5HxzKfI46hzjfmE4xL5CJLMJ
   C7D5BIKcJsjoUl9jth67NvwlyoVZ6P/Yh7ampJDLHHgbU+ytJ1LORQLVa
   J+sGka3gzfolzP2iMjHVBZbPFCIb1mz8z3m7cxi1fmoqhLua6OJ9jnczv
   hY0n0bIAB5WRpZ3am1I09oB8BMnNgvAVVt28Xws/ILHoIAXB13U0RC3Qp
   Q==;
X-CSE-ConnectionGUID: mHjIG3BbSh+FU5nTy4DyxA==
X-CSE-MsgGUID: DWRTenfxQiG/kiGvNMIkTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5032856"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5032856"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:36:54 -0800
X-CSE-ConnectionGUID: OiNukyfLShu0PdT54pq6ZQ==
X-CSE-MsgGUID: w8keRPvtTCqQ9gcGIu5PLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13578284"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:36:49 -0800
Message-ID: <bca3d06e-8825-41f0-9188-c3f28ac5d8cb@linux.intel.com>
Date: Wed, 2 Dec 2026 17:36:44 +0800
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
Subject: Re: [PATCH 01/36] perf jevents: Map cpu_lowpower unit and handle
 uppercase 0X hex values
To: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Zide Chen <zide.chen@intel.com>, Thomas Falcon <thomas.falcon@intel.com>,
 Chun-Tse Shao <ctshao@google.com>, Lalit Maganti <lalitmaganti@gmail.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Sandipan Das <sandipan.das@amd.com>
References: <cover.1796199085.git.irogers@google.com>
 <5befc9386d80158e2437ff506a50ac20389427af.1796199085.git.irogers@google.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <5befc9386d80158e2437ff506a50ac20389427af.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

LGTM. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/2/2026 4:20 PM, Ian Rogers wrote:
> Arrow Lake event tables use "Unit": "cpu_lowpower", matching the
> kernel PMU name registered in arch/x86/events/intel/core.c, but
> unit_to_pmu() only listed cpu_core and cpu_atom, causing cpu_lowpower
> events to be emitted with PMU name uncore_cpu_lowpower.
>
> Add 'cpu_lowpower' to unit_to_pmu()'s table, and accept uppercase '0X'
> hex prefixes alongside '0x' in is_zero() and canonicalize_value().
>
> Fixes: ba56a910635a ("perf vendor events: Add Arrowlake events/metrics")
> Fixes: b8db070f389c ("perf jevents: Drop or simplify small integer values")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>  tools/perf/pmu-events/jevents.py | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
> index 34325e6d7e05..0a361b9bd8be 100755
> --- a/tools/perf/pmu-events/jevents.py
> +++ b/tools/perf/pmu-events/jevents.py
> @@ -313,6 +313,7 @@ class JsonEvent:
>            'UMCPMC': 'amd_umc',
>            'cpu_core': 'cpu_core',
>            'cpu_atom': 'cpu_atom',
> +          'cpu_lowpower': 'cpu_lowpower',
>            'ali_drw': 'ali_drw',
>            'arm_cmn': 'arm_cmn',
>            'software': 'software',
> @@ -322,7 +323,7 @@ class JsonEvent:
>  
>      def is_zero(val: str) -> bool:
>        try:
> -        if val.startswith('0x'):
> +        if val.startswith(('0x', '0X')):
>            return int(val, 16) == 0
>          else:
>            return int(val) == 0
> @@ -331,7 +332,7 @@ class JsonEvent:
>  
>      def canonicalize_value(val: str) -> str:
>        try:
> -        if val.startswith('0x'):
> +        if val.startswith(('0x', '0X')):
>            return llx(int(val, 16))
>          return str(int(val))
>        except ValueError:
