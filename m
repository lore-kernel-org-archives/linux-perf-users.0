Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797319520;
	b=n9sBF3be87uRbAjUzF9Q9x577Z0g/Ev/79TqsBBcP1o0nXHpTeFLhc1cD12T3wy+lQjf
	 ib6zJ+S503mDUso+qagnaRGqdM1LRFHrd/Gg3/pa2WasIQjYf12R1DjIUdlTR5VMDjN8S
	 +iSjrq1WmVXnEELdSPcruQLAKL3AMkYx0mj3Mksenjyf3qhGUxaT/vxj/YeFqUfYqok+S
	 LfhFr+/wBznuyXuzKNzzkdZjpvljjEl9SZGsao/X5jlxRAqtnMPKPNsoCbh+25scbhnBk
	 92Ss0gGsnJkaR9kSHtfScrhui/PBRN2z+GQOSKUmTK7Tuke8vAGky1vpt/il8yDxMzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=w4Z5axL9LwBv6DlRcVrKo4HhwULTo/6hZcCExUB/nX8=;
	b=AldBNQDXLsccpSYnlrFlFzXKNI2Ir6necocWWQUxVe7CKJ77mHitCVpGUAHwe8+EcSgY
	 RJ+HO2kTZW0HLt9Gr91yrOVeaT5mSTvQfIGTeeR0CTxOWCeZYUpk4grO7L3G+l9PiaJUB
	 XHfFTSEDyCy2JqB1YUCT6IGlXnLjI2N8uc3kO/1PpzrsMWseKqBaHNF64cfZSFuC408NG
	 Ek7k+tm9VePHJewb5Lq66Qg7fQ8H3SLMrieBJU1QJL0Jg9RnGDrelDsvAhFdWiBD+dbTp
	 16I3HyQDxKx2RGKFWmFzn8bxozlkYJDAj+h/C2zUkFu2CFds0AatVEbNLCHe+wYur+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HXCMTZC8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F17B606A31D;
	Tue, 15 Dec 2026 07:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F17B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HXCMTZC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797319519; x=1828855519;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=w4Z5axL9LwBv6DlRcVrKo4HhwULTo/6hZcCExUB/nX8=;
  b=HXCMTZC8w10cnHNnnod6N8ko6CXJWp4QM7/epkDUoKuSiKgWR6NClB2l
   7aM+3roLxYgFD9ihonfkpP4epLJEuunn4HIKQYKVq2rCIxpWMyR6X0xPr
   wCpWKqYQuGOua84haQCweQGcYhJ4rhC9F8WuQYYBP3YpWcFO9xbuzS930
   pdPRFg3QLnGwgYaFFqQJS2nemNzVBwNTYNqObejQu4nppVYN2BvIifW/W
   VxiYwefdXI1AWYVIk5LEVDucJS61lUcci97BwbzfvQE+/Mq0IU5bDUiH0
   LIuvw9K83XDE5ajGqKawLTRAUFwP8gY/2l9uyRFjdZShb2w87sHnYsopI
   Q==;
X-CSE-ConnectionGUID: wVKw56ClSlelFxoGQ1oZgQ==
X-CSE-MsgGUID: FIyuzfDlTmC6Ase3KRiLRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6299255"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6299255"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:25:17 -0800
X-CSE-ConnectionGUID: Uk+t6tSpQrS5Qs8/cvAS/A==
X-CSE-MsgGUID: e046swYHSheByGphPiBa2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18538249"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:25:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:25:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 23:25:16 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:25:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kWcIypVSMMfdmVEdPIpzxoJGi9z8tA+cGY+B1iEG+sc8Wul9IQULszI2z4A56SuLPP/spA1NhEqj9mZMFj+7F98ioyfmbycDt2jyEIXyUij46nhgUYsl4IcecUOpUQZ88F26dcEa6KL0U2cWLfHFcJUD1ilj8gWDsFPmrJZn7PpUkgWb7FlP90QIDbM0R9QehhwNMEIFnMTdFotSwhn/ykrHpfYiWwF8auatItH8Nm29iQYGG6tOr5QhgtsdThg26uq5/i7Uw0mSmSuXMPPn6pyX9fslD+tI2sZ6pTnx5HK49pTSxIDg4Rgx0q4KYgyqvDL718DBeK+VEAkMhLpFpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w4Z5axL9LwBv6DlRcVrKo4HhwULTo/6hZcCExUB/nX8=;
 b=kZLYYnpTf7waPEd0TFTuTfk7sTFqZs+jJZVITh5RwWLQfqUODGrmcbY11QtyFCO7/vmZ8WT1E2+MtUneb+LqZaB/2GIMZmkOdZH9XuhxjTArHJtVJylmtxGADcH4tt/8VFGLPwJUK41pdVQRUYIOA4BZcW4LBWNDTRwrHbQnGhcEM4tQ43aAS0cq6Iu9Gi4AoHwlA83GNTqgI2jGaPZKkXmOH6ZDbWVg0FxScmYf7tknzUq+vLuiRMwnXtxpGMtsD//0UpADiUTkm3cd6nddpjX1eCFr9DAVS8QRNgwLPBoVDUF0Cw0+FWkXMgfURLvg3lwB2tLXW93h0zIAyLSomw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB9494.namprd11.prod.outlook.com (2603:10b6:208:59c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 07:25:13 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 07:25:13 +0000
Message-ID: <6319ed98-afdc-4830-b598-4c669585e4e7@intel.com>
Date: Tue, 15 Dec 2026 09:25:06 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned
 regions
To: ZhengYuan Huang <gality369@gmail.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, "Arnaldo Carvalho de
 Melo" <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland
	<mark.rutland@arm.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, James Clark <james.clark@linaro.org>, "Thomas
 Gleixner" <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>
CC: <baijiaju1990@gmail.com>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261215034551.2570984-1-gality369@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261215034551.2570984-1-gality369@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0004.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::20) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB9494:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ce856a-d590-4e9e-88b4-08df5a7c8edf
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|56012099006|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: KwC5f7tE7vmKQVvd84sPRi9NDuwTdvSF7UUnf5DedaFrNu/vEr4i+fBm+UgybnLR62OLpIIXTBbey36CFC8mewkn6kxAEz8ATtUFOeMPitep+mkusK/dA+XI6NS+BWyr0qAtHjQeQRERX2UUWUP3HqMNRWvbFiLdg76aUB4AnfPjufiWu/NFvKE+Bga0KVLgvbNl//uCaxmyHeLjFmqgpkg4LlIpLQ5VPQ+5+kdGjN0pq/EeuMR7xWNJvIFvwKAcuwDtuvM/sGByq22O2tBWidfCpHFc22QZH2+U8H9eS4M/C1cvFO0aooTjMzaty28r8m+PutsoouSB+f3ueE5AtykmQX4jcvxpw1l0sZQ66GBXk09x4iMj5rAO9uTm6tkwGpD6Al4xLyjY2CDkMpVQZrvAH6wyHmUHEfFaGo+m5qXs+8hwNhi7WOr1EsO8yRpY36RfM+RYnp3g5fO1V4vxOfm/cj3Dhd23rDIhgtvakUOjDgDUbqMZ/JitgJQtb6CwZbtlxPdReDDKG2lpC+UIH9ycU5QgzRCa/blXqM/k3m6q3KJLhFJh7IjnVtAQGQqAeyMFP846gbrmkrfq+iXPQV+zDFxN2SeOiPiZOe3iLjlAoPSFBVZMU4jvfoRXIRjF7YE4mi8FsabEpaHo9EOVmN0yG7wv4th1kNmEjGbG5fn+WrfDXfdoPyDgG6KvV83UZaHeGrmwBzwglcDTrgNC/A==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2Z6NXR3Vy93RWp0QUdZNFhRRG1Vc3JQMGhkZmlsZ2hRMmpmNHdVSWxrVkx2?=
 =?utf-8?B?NHpMNjRKZWpWalBsRUl2cVdSZ0FPdnJxRTdwK0NYbG5qeEV3R2plQmFiRjBs?=
 =?utf-8?B?QlFXRndnRG83VmVjaU5idk94dy9JMjBuRmpOK2pFODZUVXZCTE9mdndvd3RY?=
 =?utf-8?B?a3F3UU13VnNiV0Rock5nTmlOVmVOVFJEY0JXMEhUNlVZSWtCWWExZFRuUnVG?=
 =?utf-8?B?RlJVbkZTNUZneUJ6WjBnNDNUdGdJc0FNbDNWeFZ1NnpJaWZCaTAvL3ZodEVO?=
 =?utf-8?B?bEl0YTNwUGdHMXdzOStwSjRpNmpYZU43c0hmZElWcjFHUHlSS2tCdmpVVkFs?=
 =?utf-8?B?SkxsVTdubDVFeUZYUVBlS3A4djQ4N2RubnROZGJZSEZIUXdHZkg2MFFGclVU?=
 =?utf-8?B?aVVKSWJNc20yR2U5WGVxZXhsR2xuendDNFVmOHR0cmxhd1BhMmxJaHgyQjc4?=
 =?utf-8?B?YXQ4RTRXMkhpTEhJNnlacXE0ZDgrOEFzUDNTQ09tOGt6WXFndWs0QUtKdG9o?=
 =?utf-8?B?NXdnbk5zeE1oN2Q1bm1tOHJYYzNzSGh1N0h5K01ZcGNNZkpDUnk0Yi8vWkhF?=
 =?utf-8?B?Y2tYaTh0bUYyeENHZXpHaTQrVlZiNTM3a3JZdDliTjVnaGhTd2JFV1BGK3ZW?=
 =?utf-8?B?YjJ0UjlzcllHcnBseWIxQ3ozOUF0UFNyNEVqS2x1RS9mOG12blRsL2FJQWNx?=
 =?utf-8?B?dkFtTmZXMFJubkUxdk9sNkNHZ2lQQWJSbFVBazZVeXJHK3JnTDRCY0JCVGZP?=
 =?utf-8?B?bDZlZ2s1UHdtcTZYVW85WTJYOWIwcWk4eFh5bmg3d0pXa1FrR1p5dm1uZ3hz?=
 =?utf-8?B?VmxUZkl4Vk95YlBJem5vV0Z3NEQ5aGErOEZlMjlnNWNmVHhGaXNZWGtSUEtz?=
 =?utf-8?B?ZlQ3cjdyY1BZcVNtRVpDeVlVUUQvUHFZMU53MWkrU3l0UGwxditFQlZydGRt?=
 =?utf-8?B?OGwzRUg1cVB4NTN4eFBBSjRibjZtS3JHaDRlSXl5VXJBRy9ub1h6MVEwZ3pO?=
 =?utf-8?B?M0VrdTVGN2lVeVFWMWd4dzVOcFNvVnpxUTR6aTNpUFptMUlndEp3NUZiRFBK?=
 =?utf-8?B?d3hheTdtcW5VWDBnZE1lNlhuYzBHYlNJSDFHRlQrNjgwK2x3azhGaTJkKzBK?=
 =?utf-8?B?UEV0ZDd0bWJrcDBIR2lYYmtUZWgwQkRYTEU0QnVwYlhrNHdJSmJrWHFoYW1m?=
 =?utf-8?B?ZEE2WVo0WkxuazZqZU5Ic0tsR20yWklKN2RpUGNuRUR5ZG5wd0MvcklySndH?=
 =?utf-8?B?MXZmdGdNYy9SWWZURkRRWU02a1JRbVBqU3N2blVpL2V2N3I0ajYvTFRIZkxv?=
 =?utf-8?B?dWlxNkY1NDRSRC92UzRGMTM1MzVia2JLT242ZDcvaHE4UGV3QlBtQ1NFeXRF?=
 =?utf-8?B?REJ5SXVVOXVnbGlwdHRpLzl2Nk5VeUYvOStnaXFBUEJlYWhLckhxdktkT0pF?=
 =?utf-8?B?V09QSm9uTTVFWHdCcVpONGVYT2FJOGpXeG9Vc0x1eFBwYkNXOXBQb1Q1Wkhh?=
 =?utf-8?B?R1pPTHQ3TzAva0czc3lPWEhaeDBnd2VqeUtXVThiNXNBOUFXR1ljWHRzWDN4?=
 =?utf-8?B?L01KYTRCSWVNM2VEaWVzUTBnWmJZMGw1bW9UdE9rTFlLdkxZVHFrczRTalU1?=
 =?utf-8?B?cUwxNVpOQmhCTlEyS3Y0enFIUE00d1Irc0xSaVR2dHNyOUdCdkxGUXBKbCsy?=
 =?utf-8?B?QUFIK21aRVRIdHErMjZVWm1NUGM5RnlpN2dJVTlUOFczNE5vTXc4TG5qekRt?=
 =?utf-8?B?dnp3OWJnNG9oNStqWVJnNDloTGp3SUZuNGNLOSt4UHMxV01WZW5PZXU4M0lG?=
 =?utf-8?B?ZU5kek0wSGJiL29ENHZtVFZoWXl4Wi9RK0d2OGRDcnFpTHh6OHdyTGsvK0xa?=
 =?utf-8?B?TlNUWktXTGlMaW5MSHJrb1hQRnZlV2tTa1VDTlJ1U3B3OU1SQUNhWnRnMGRu?=
 =?utf-8?B?OWJmT3hEMzdoTUdoS1dzOE9jaW51Mk5YWlFsbS9RaUYvVGhEWm45U0xkL01M?=
 =?utf-8?B?N0pmUk8yNXQ3b1JreFN4N1dqRzI5OUptT1JpaUVSQjFQeGFxN1llRlpqUXda?=
 =?utf-8?B?TWJCdERhaTc5VzhFVU9IN216eFFnTGhRYVZYWWVvQzV1K01IOHQxYXZCZDFH?=
 =?utf-8?B?bk5QM2N2d29DTU1tV0djZ0xkTVRqL3lXeE1MMWhVZEZBdDdQVXI3TExZckdB?=
 =?utf-8?B?VUo3dllqcjZlckVHTnpEM1BzVnRjbXhvZXp1NjJVb0toL1V1S3lJYm91SFc3?=
 =?utf-8?B?ZG15bk9MSEtpU1RhSDFQN2hJTjY1N3ZZdTRMU2hkQlRVRXdqNzM0S1RVRllG?=
 =?utf-8?B?RlZnaDFlQ1pMVzJwSGM0aEp5QXkxY3ppKzVya3FPNW1hTXVLMzVjWmpzZFR2?=
 =?utf-8?Q?uDPE7xyOxhPFlf64=3D?=
X-Exchange-RoutingPolicyChecked: JTAE6vBRBcMnAGMv08bUslLtc0gETuMnpwN/TayHYc/SC1C6/0jZHswEnVSYJQed4Z0TmWN0v66P9aBgpeJbJnxpWTbKLJnfR2bqJ3bhUEWcfGQRRYHiZpNUVgWrI7XysoFe4nbRCHOSBZMQTJOwBX07ajlSUlh00k5wKvAej6NjS5+Lg7mtoQWN+oqPeqjM7gRDem984inGErauHErkiB0x/7h9N3BM1DOzcuMP8QA1OXgqBHCw4Z2PmmXkaij8dJVKDaqX+43s9Ah+yxW4zCp3c4dEWICICghekcoQ961XIP2+9goV2zHp96G5Zi4JDij6UgOhmtlQFdQIJ9WjBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ce856a-d590-4e9e-88b4-08df5a7c8edf
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:25:13.2608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RIxZR91/KzL44dgK4fLcNjubRdMWkjgPRAzXi5Ry95yi61h4z043XQ9wXWlSj0+gBxNomaVVHA/CqSpbijDCyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9494
X-OriginatorOrg: intel.com

Thanks for the patch!

A few nitpicks about the commit message:

Please do not refer to regions as "unaligned".  That would mean they
do not meet the Intel PT hardware alignment requirement: physical
base is a multiple of its size.  But that is not the case.

The bug is that code assumes a region's position in the AUX buffer
is a multiple of its size.  That is not the case when a smaller chunk
comes before a larger one.

Please improve the commit subject and commit message to reflect that.

On 15/12/2026 05:45, ZhengYuan Huang wrote:
> [BUG]
> On a host with fragmented memory, a non-snapshot intel_pt event with a
> 256MB AUX buffer, enabled and disabled a few hundred times a second,
> now and then reports a 16ms window of 270806656 bytes of "new" trace,
> more than the whole buffer. The reported range is zero pages that the
> hardware never wrote; the buffer is then "full" and later starts fail
> with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
> the phantom data. Kprobes on topa_insert_pages() and on the return of
> pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
> buffers with a misaligned region had wrong starts, the 22 aligned ones
> had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.
> 
> [CAUSE]
> pt_buffer_reset_offsets() programs the hardware to write at
> 
> 	head & (pt_buffer_region_size(buf) - 1)
> 
> within the ToPA region that contains the AUX head, which assumes every
> region starts at a multiple of its own size. The regions are the chunks
> rb_alloc_aux() got from the page allocator: each chunk is first tried
> at max_order and rb_alloc_aux_page() falls back to a smaller order only
> for that chunk, so a buffer can be 2MB + 4MB + 4MB + ..., with the 4MB
> regions starting at 2MB mod 4MB. In such a region the hardware starts
> d = (region start % size) bytes away from head. pt_update_head(), which
> computes the region start correctly, then reports the gap as data, or
> takes a write pointer behind the old head for a wrap and advances
> aux_head by almost the whole buffer.
> Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
> for AUX buffers optimistically") this can happen on any CPU; before, it
> could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).
> 
> [FIX]
> Compute the offset from the region's start in the buffer, the way
> pt_update_head() already does, with a helper shared by both. Affected
> kernels can work around the bug with a small aux_watermark (e.g. 64KB):
> all chunks then have the same order and every region is aligned.

Doesn't that only decrease the chance of the issue

> 
> [REPRODUCE]
> Fail the first order-10 allocation of the AUX buffer, e.g. with
> CONFIG_FAIL_PAGE_ALLOC=y:
> 
>   cd /sys/kernel/debug/fail_page_alloc
>   echo 10 > min-order; echo N > ignore-gfp-wait; echo Y > task-filter
>   echo 100 > probability; echo 1 > interval; echo 1 > times
>   sh -c 'echo 1 > /proc/self/make-it-fail; exec perf record \
>       --per-thread -e intel_pt//u -m,16M -- ./sleeper 100'
> 
> where ./sleeper does 100 rounds of ~200k loop iterations and
> usleep(100), so every sched-in restarts the trace. The 16MB buffer is
> then 2MB + 3 x 4MB + 2MB and perf record writes 63 PERF_RECORD_AUX of
> 260MB in total (272.6MB perf.data), mostly zeroes that decode as PAD
> packets; fixed, 104 records of 6.5MB (6.8MB perf.data).
> 
> Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5

"Assisted-by" tags are no longer used.

> Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
> ---
> 
> Notes:
>     Testing: builds without warnings with W=1 (x86_64_defconfig and
>     i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to tip
>     perf/core and perf/urgent as well. The reproducer and the kprobe
>     scripts are available on request.
> 
>  arch/x86/events/intel/pt.c | 38 ++++++++++++++++++++++++++++++--------
>  1 file changed, 30 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index 3782af40f0..bf148a585d 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -868,6 +868,28 @@ static void pt_buffer_advance(struct pt_buffer *buf)
>  	}
>  }
>  
> +/**
> + * pt_buffer_region_start() - obtain current output region's offset in buffer
> + * @buf:	PT buffer.
> + *
> + * Output regions are the chunks the AUX buffer was allocated in, and those
> + * can be of different sizes, so a region does not necessarily start at a
> + * multiple of its own size.
> + */
> +static u64 pt_buffer_region_start(struct pt_buffer *buf)
> +{
> +	u64 topa_idx, start;
> +
> +	/* offset of the first region in this table from the beginning of buf */
> +	start = buf->cur->offset;
> +
> +	/* offset of the current output region within this table */
> +	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
> +		start += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
> +
> +	return start;
> +}
> +
>  /**
>   * pt_update_head() - calculate current offsets and sizes
>   * @pt:		Per-cpu pt context.
> @@ -878,7 +900,7 @@ static void pt_update_head(struct pt *pt)
>  {
>  	struct pt_buffer *buf = perf_get_aux(&pt->handle);
>  	bool wrapped = buf->wrapped;
> -	u64 topa_idx, base, old;
> +	u64 base, old;
>  
>  	buf->wrapped = false;
>  
> @@ -887,12 +909,7 @@ static void pt_update_head(struct pt *pt)
>  		return;
>  	}
>  
> -	/* offset of the first region in this table from the beginning of buf */
> -	base = buf->cur->offset + buf->output_off;
> -
> -	/* offset of the current output region within this table */
> -	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
> -		base += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
> +	base = pt_buffer_region_start(buf) + buf->output_off;
>  
>  	if (buf->snapshot) {
>  		local_set(&buf->data_size, base);
> @@ -1210,7 +1227,12 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
>  		cur_tp = topa_entry_to_page(te);
>  		buf->cur = &cur_tp->topa;
>  		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
> -		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
> +		/*
> +		 * Not head & (region size - 1): the region need not start at a
> +		 * multiple of its size, see pt_buffer_region_start().
> +		 */
> +		buf->output_off = (head & ((buf->nr_pages << PAGE_SHIFT) - 1)) -
> +				  pt_buffer_region_start(buf);

How about just:

		buf->output_off = buf->data_pages[pg] - pt_buffer_region(buf) +
				  offset_in_page(head);

>  	} else {
>  		buf->output_off = head;
>  	}

