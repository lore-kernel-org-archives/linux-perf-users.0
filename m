Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590410;
	b=nPfiaWpPeEsElfmHa0lN+SmdMojKiF2N5NgvrVnwRux0gjTq+3bBDexMgzjNKKxpjGMD
	 K4jeZrmUvceC9lrwQhWrWGbNVRieCbMGWqjtODVYII0zlnXaARepDvLMZRh5duDuu7nv0
	 7tup+egcI52xirq7nBgmkVaANvZsFqkXxNXvW5R0sLh66mgFKnfD9sHLAKlFaTXVZOImT
	 vIASbSe1b0sGqWWduEE8WOa2RmSKbhKBFj+pcvXtJinrCbUU9DBv693UaLGmvxt2AkAm3
	 9GTk+FVr2ZDZUPSIz/qODReXDpUXdKD+phDYJn3LXeMl+il54q2qx7bZyNdermpvUQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590410;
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
	bh=XaZ4ykcTjzjENIHX9tDqhKdslgRZzDFtpjTBqW8WwYI=;
	b=g2vpse4yKbctepzsLW2dvU7VaRN/j9Oaurdx2B8efCdBL+wh6Cp8jJLbN6IQHyvwvSV0
	 6oecVk2+SoWEnfEFtWT1UcvjU3FCuu45p/Qcl+x21GCA3dB/PRTg0YZ1YjnKMhDptUxab
	 rO6Ohzpe23WUhrcIKdfyxLCD8E1puTaxLpt+zpTgksxItk8uqNdMpuqbo3LOhg5erHxbn
	 vAaXUol7HKmL19xN4ojIckA97FEEbgQLFFNith9i9KpKpSXKsUiomHi0RrTB77mlKxs3+
	 GQYdkLQ0zA88WW369xPrYRNtNhs0o1/boasO981MLopGiiiBuqC4YGgQ7UtwWeuvFJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ox2jHXVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A21606A32E;
	Fri, 18 Dec 2026 10:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A21606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ox2jHXVQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797590410; x=1829126410;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=XaZ4ykcTjzjENIHX9tDqhKdslgRZzDFtpjTBqW8WwYI=;
  b=Ox2jHXVQ9JuVqGr96SWFDElhBEQOov3Uyb0JxEpRkG5nUDvi83vJrvcE
   Pidaz/t9L4KXa6AKzOnyL5rbJPS6VrllQJG/b1sbiWkTM5JBkaD3HS8fI
   e0ppti8CcgtjQXpsuiGOHU95Re9I1wXdXuaaZn0ZJtr95dtOQH0qM6IDM
   FBU4tOZ8ATBsCCykeFOBG7isJseW0c1AAlkEOIT6LjPG5s9vofD0zqzbu
   pypQZUdSR5zdws7YkZLiF73PpvO5pT1rgJoJxipPMSQ1t1iVd46nDaE4I
   t0nVZrA0rlJogJeFGK+ORxoL+TFJnvfTsh7tA0tY9DgC9D40PgNFHhgtj
   g==;
X-CSE-ConnectionGUID: r0YOv9fbRPGpQm4CjZC0Qw==
X-CSE-MsgGUID: H9QqngMtR16T4kVLdF2NSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6680971"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680971"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:40:10 -0800
X-CSE-ConnectionGUID: IaAWG3ryT4Gx3dNjxwFlxQ==
X-CSE-MsgGUID: gCvd/aknTYixfs5HlSisFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062767"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:40:10 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:40:09 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 02:40:09 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.4) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:40:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rtvtZVGOQ60+JCf5oa/bma+qidCI+rSNErSn6xkq+4D16ICkX0dZcsPPbkks2934kahqxEOyVcVKVBKPqd0jWWPPCq/GwVFEFKyKM1b6UftnnHYg1T1XKgws9xWeojrRpn4ZZ8m7atQze37Lw5IT//rwYNHz9D0IdqEJp+O1SCQrePZERe3Yen21Ch5GTo75Tb6oSlpK0EKG9KPng9WbZ2e8720TeNxg9FlqhsOGr8Sze/yeerBMeNEUanovj+SqpPpQwSxg7DJrvcFT3fbmgnC9NgGegPwyl0oPlIOCn8yIBLk7jfcPlVsyC/wbqtQ9+CYWLlvZutAaWBcPEr6Org==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XaZ4ykcTjzjENIHX9tDqhKdslgRZzDFtpjTBqW8WwYI=;
 b=eXG5UxJLY11/l7gn6nYCvg/m2UhUbib9VlwGOHLOhDuFP2g9I81zVlg2X2maWmeoPq/JfrrA5e80fc3TDje5vg/hhGy6t+NhdXcX/ESGVEx+Zr7yWQHJttZ31cVOMIl/eyrEWQd1ct6EFVtN1VUunKrRycNAQuhLuQefOM9skqUBbylj/NnAsYK0ld5xEFQqUDe37TR8TVtUDIWQORpc5lZd5JmzBquApaEL73zFSLcB0W0XxAHaow45OUrT+Kk3ldP5sDtALhr8wC9W4TA6bfEmJPOCSQqKkmPjevNSLKLP+ZfankTpG126hVMMUxgw64euCrGcs5kDipGBPUcEyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DS7PR11MB6151.namprd11.prod.outlook.com (2603:10b6:8:9c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 10:40:05 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:40:05 +0000
Message-ID: <957771ef-1f3c-4418-8cd6-525d3819f1c0@intel.com>
Date: Fri, 18 Dec 2026 12:39:59 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf intel-pt: Fix off-by-one in AUX output hardware ID
 check
To: <zzjas98@gmail.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, James Clark <james.clark@linaro.org>, Andi
 Kleen <ak@linux.intel.com>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0245.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::25) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DS7PR11MB6151:EE_
X-MS-Office365-Filtering-Correlation-Id: a98082f6-b434-4cf2-90f8-08df5cf34713
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|366016|1800799024|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Tx4zB4qF6HtXvlHVfv1ovM79E+N10nPLP91C2XaokFTy+RIn0UqhH1p9YuUE+i3IHiMp+mVFUzknZsDNeZaPQhnGPdp+MgK8vOa6VxJRKqmn6/4z4vrj6KEZvn5h52p7M/GBVniADQ9bTlKn+ucoTHbyosuD4wRWzf/z+vAKbnuYTfIgy+Zcp3ADwuwDrJHOPvXuOkPN26kBvg4kLch7hjRk1MIahqP7E1mEo25Sjwm1wvTxoJoUiKxSiTi4aMf4jyqvqZBs1vLCfu/hIvEVluY+9pM6P3872B4II74eZF0vJ+XZjL4gJQGGUOwwQnt+raybmIzMVubqPRrJ7FzNEbaubWipcrh4hx+OKubdjukFPm5elJfmwmXvfCO+OqwSxgvOHy8FjHTnhcr5VEXa4Vk9R8AMkFMpvMncJrqYeLCrDHPWtetidoqSN41ctgEs4loiq62YxeuBD/CPcjTegK7tjaYluZaE51YTxFDb5U/h+yy+YB0V8nQh6M5SIWqB2+jINSXqO3+msJbPiMGnlhBDObVJb2Xw51fwN9iuqPozrBfFH1qA05wwhWUGtEF88Zl7TExeeYN+sxo63uB1lo71qczwAnr+xwD0Jo0++L321LVmXxQo3nTe2EMCyR4RWuJu4yEJW0iNG5Z02eqnKp7Bey4hPVLO28RXoxmHIAU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUh4dnlyV29XNEU3VTZnQlY1MHRNS2FWbVNJcFlJNGZnNW9wWHRzTWhEU3VU?=
 =?utf-8?B?NDlLVEkvMjYxUWlwWjhqT0xKSTFJRFUyN2VPcXphczN0SzNUT3FpZTh1dktx?=
 =?utf-8?B?NDIrbGI1S0x1NHBoZy9kaTBOTFVCMEdoYXAxQkd5UHpicUowNlp5Q0pBMUdH?=
 =?utf-8?B?MlhQRWg2NGRpYnU5d2hsKzZlWThVMWRwLzc5bnRIdzhjWTVvVzNtQ20yM3pv?=
 =?utf-8?B?WmxkS2hpK1g4K1dwZ0orSUZieTBnT1hXMHorQll6WFZSdDNtVTJURGFpZjAv?=
 =?utf-8?B?UFgra0tkak92WDUvdURQVkFUSTdqL3FnUlRyWEpCbW4zdlFDN3d3T1U0b0lv?=
 =?utf-8?B?bk1Hbm9XOFM1L09ybGdCT3ZjeWxrUFF6ZEwzQjVMWHFzeEE5WXp2UldkdEtY?=
 =?utf-8?B?bFdxTy9NSmlILzByK2U2bCtrbVphdmFwWExBZG93SHdvMGJqbzNlaUNqVWUr?=
 =?utf-8?B?L2prSWZTS1l5b0IzenRDdC9lMk0rT29FZGxFeFdoZk5JQjZ6RStrRGs3ekVX?=
 =?utf-8?B?RUlmazlnN2xQVlpHTG5EZlU5MWlvUy9QcFBiRVNSMmt2SXROQnBwMVlYbGw0?=
 =?utf-8?B?dCtnUGVVdm0yWE9HZkthaVB5ZHNzeFhyQTA5MVdkZ09BUDRSeGRBWm5ZTDdt?=
 =?utf-8?B?RThlYlJZMC9IZ05vQW9kWXFzTnRTWWVEQ3F6ODNyUlN6bWVoUTlwUHAwaDVp?=
 =?utf-8?B?VzBEdnIzemhCeDVBSEt2Zk9KNVhzQXpvVEpxRzlIOWcyTi9oYWd6eDJFMThi?=
 =?utf-8?B?ZDM0a0dncWRYV1VDQ3RJV2FxUnZwVTRVaFk4OURLSFc2eERVRERzbHlZbitJ?=
 =?utf-8?B?TGxkdzBCakk1R2FJblFJSW9EK3RFa1VrVUxVNlFtb2M0Tkc1MTQ1ZVpoWXhr?=
 =?utf-8?B?dHkzRmV6NHNlNmVqOS81amY4RzBWS1Vmc0RyVXpTWFpEeEV6WlkzTDJjSGo3?=
 =?utf-8?B?SGw4OCtpRGRJMlVUMWNKQ2huVVR6ZTVabWVTbUJiZUl1UHdadWZnd2xyUExs?=
 =?utf-8?B?Z2k3Q0ZwYThvdjkwSzhHRVVMS2xROGFvakE5RU1RTlo2dGZ4Y3c0M21PMlgv?=
 =?utf-8?B?Ukc3a0U0SlR3Z1BpcG8zcUFPK0Y4TDk1TXpobDcyb0IvbU9iV21rV3NJdXU4?=
 =?utf-8?B?TXZ4VHZoOGxGVGYxenlBeDJieWtRMVRpakQyS2htbEVHcXFidzZYblRZNDhU?=
 =?utf-8?B?NXBXSk1na01wYVg4QVFZaVBHQ2N6VEJmU2lCenRydFIyakJFMW92WmZyenRY?=
 =?utf-8?B?T0RpZlhKQm5ySy9FcGxBbmhUcWxNUEZndmsyTW1IWVd3TWlESGJMYytCcVhW?=
 =?utf-8?B?aU00TXVnYXh3elZITmhWMkZyYkR0UkhmUXd6UWcvL3Y4d1orQm01RFR5Sjh3?=
 =?utf-8?B?U2xRdGdPS0NyQUxlcGpmc2dpS3lMT20zUGpsd28yMWVFOWlGeW8zc2tWWkM0?=
 =?utf-8?B?cGVYVzkrL3RzcjA0YzBoZ0JkWXBlQ1FPVEh4Y21RMGVNZ1NnbFQreVVZcUg1?=
 =?utf-8?B?bGh4a2ZvdDZFbkh0b1lKUXhqQWNJZG5qUC9CTmIyMUFZZHd1c0p2MHJqVFF1?=
 =?utf-8?B?Wlp0WHArUG82YTIyeG4xYXpOR2xnckgzTmhVWXRlcXhnVStnU2k4Z0tWeXdt?=
 =?utf-8?B?NEtCMWQ1OFR2azI0U2U1OGlRTmZxa1VzWStGL1FKSkJpQTc2TUNSaHdXSElH?=
 =?utf-8?B?OUVlWERWVmpVMSsyaFZZNE85ckgwdVFpYm1UZHlkMENCSzYvZGZ5UjN0UHBE?=
 =?utf-8?B?RW5PamhVdFJBM3lKSnFYSit6NXR0K1NYdWRELzZKU3JSc2Rzemo3RXJnemxa?=
 =?utf-8?B?eVJGbXpMbDRvaERSRmFFSGtZbFFUalhGR1pycWhGQTJKd2hVcENUejEyMDlt?=
 =?utf-8?B?MWFIanlRd01sQlRZcERPZVVkQS9Yd1RQTlhueFhmMW4zR1BnL0xJdzBQdFNU?=
 =?utf-8?B?NXFwK2ZWSmRvSWxYTHYyVjJSbnRIQmxwQXRoZ2lFMjNTaW03ek4xWks0RHZK?=
 =?utf-8?B?ZTNNbUE2QXM0L0Y0S09HNzk4ZXlrZENrQTA3Rjg1L0Y1K2tXdkd2QjFESzVK?=
 =?utf-8?B?c2F2eDlnS01SVXJ3L250WVFVa1EzaDRpK1FNOTUzNGd3UkFBenU3eHlNSjdI?=
 =?utf-8?B?c1FvL0N4dDNsbkZPUUg5NVMrTW9BbWw3V1R0TkQ2ZFJSYzBEZEh0SkVhclJV?=
 =?utf-8?B?alZmZm1aNk5IbWRnZGlhSStpc0RERjVCaDlVUVBMdFFySjZ6QzN4T0FXV3pQ?=
 =?utf-8?B?QVNoQ29sY242YnVtd3pzeU1GcVdWSEwzQzJybFUwbHgxTmxKdUI5R1RONWhD?=
 =?utf-8?B?T3BoSUZwWDkyckZHSlZuN05yUjF5b3ZzY3FDWWtPTU9GcVNTMU82TGJielor?=
 =?utf-8?Q?/vLC8dtjPAu9vIDo=3D?=
X-Exchange-RoutingPolicyChecked: mfY+lRmAsHzoGYYK95O+ps6wHi7aiaBdnSukW2KtdI5PfaDLPZpqRipM+q+tyLZWOjAaRUEc2AmY5p9vJWMdcaNWVfw66itR9vAXTvRmBwK2ryuifwOJhQDm72cQ8F8a6sn66kLm5fdvlxHrDIix0xj4+hEMX6G3LreL9OGtoaney4H0of8kBC4BBg0OMKKakNemX+S59OsqTKAG05hfKLo9ZSUkjkXTKMlCpAAh7oqGNmeP2/UsKEGRHztuyyEgBxQbVIpaS0iQhhyPNvJET9o4p3a4ql4m6S5moNo0oxsGPs1TVcp6wW4WkDIYpmNhP4c/YbxKtyARZB0L2w/TTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a98082f6-b434-4cf2-90f8-08df5cf34713
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:40:05.2998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MCUSgrZhNxuMvs8xAjtLy99YaE+ND57GfrMNopjtCraN4xTeVTn2qxJzSHSubHlw3X37OomIH+tWc3Xor0qShw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6151
X-OriginatorOrg: intel.com

On 16/12/2026 00:03, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> intel_pt_process_aux_output_hw_id() rejects only hw_id values greater
> than INTEL_PT_MAX_PEBS, but ptq->pebs[] has INTEL_PT_MAX_PEBS entries.
> A PERF_RECORD_AUX_OUTPUT_HW_ID record with hw_id equal to
> INTEL_PT_MAX_PEBS writes past the end of the heap-allocated
> intel_pt_queue. Reject it too.
> 
> Found by a static analysis tool.
> 
> Fixes: dedcc0ea6ddc ("perf intel-pt: Add support for PERF_RECORD_AUX_OUTPUT_HW_ID")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Compiled tools/perf/util/intel-pt.o with the perf build system.
> Not run against a crafted perf.data file.
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  tools/perf/util/intel-pt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 9b7d315ca391..7a51ab1c08a7 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -3661,7 +3661,7 @@ static int intel_pt_process_aux_output_hw_id(struct intel_pt *pt,
>  
>  	queue = auxtrace_queues__sample_queue(&pt->queues, sample, pt->session);
>  	evsel = evlist__id2evsel_strict(pt->session->evlist, sample->id);
> -	if (!queue || !queue->priv || !evsel || hw_id > INTEL_PT_MAX_PEBS) {
> +	if (!queue || !queue->priv || !evsel || hw_id >= INTEL_PT_MAX_PEBS) {
>  		pr_err("Bad AUX output hardware ID\n");
>  		return -EINVAL;
>  	}
> 
> ---
> base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
> change-id: 20261215-kbug-l2919-1ecac07d5034
> 
> Best regards,
> --  
> Zijie Zhao <zzjas98@gmail.com>
> 
> 

