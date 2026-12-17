Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508169;
	b=vDVkvxV4EaVa/y/CcJKqcOZhibzQh0VfZWPCMbdHOqEptNhH47R3fo5YIH7/jjPn3QN4
	 M84x4HYnNKeqMrpMWNgnJ1cas3++Egsd2KfENOxGFDSGMiruIDR/zhanTfZcY0VtW1hOM
	 ntZSW3qt6j++ZyFEEdjluQbJ9x8IlOb6zYhiSzd5NuYuVaGDKW7ax9niDRybCTE9fTHKg
	 cTVldgSJdu2O7nXzddZs66ktCiEQykO6Ev9eVOkI9rKi2NUutmr6Z1rXqlL58RuvCdHw8
	 6rIK6ie5HN6gOWdDRyx4eXiZGAzCO+ATXyaGQowuDs0KZb9qQeRlV8KzI/o5vrKhZpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508169;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=R3GDduEf1ti34cI8GUPl8dL9sULeHvr1iz5ucxGXDxQ=;
	b=AzmrKCjqxDOO2bq/CYbfs1EhwYh0R4C1YlOFGmp9oBVXmlebkf5rW+OJ+f3eCz+5RJYQ
	 692CoqUD/xQist6OSb+KJRDVNTxypZYGnCy+t17hUi4bQNbEKZ00GdhMfnaHrAy4bPW8z
	 2tmBnT2kVayG78vcFhREaCi2jT1S5IGCtKJL/S0LNt93SZwbZ7hi5RxyKTvUjudWCNRYP
	 iOnZZ5YXXNrx0SWxd8p19yr9tSp2JM7IbcIiXWG3WNMl6dZd0/GlWfmN0pRGfN/y5GIio
	 NZJ5Ow28eO4EVt32km6Q6JwLaQvcSDyHhgVT3V/SB+QypbYUECaiTY++4FmgSiuE9fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c965T6Co;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15571606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15571606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c965T6Co
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797508168; x=1829044168;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/9cnHsP7qDLN76Tm2faSzUWMlkOmr+a9yrPZcf+hzdk=;
  b=c965T6ComM9etjqSRaqKS+P7xItmahqmKqZd/6fJZxzU3A8Sc/vq58gv
   nO/opWAPBUPLubwV2Ygls87uLqyL3Sd2nEwi570Jfpn2d7B9908FIGDEL
   j47L9oX8c3sdC4Xsz+eG7b0BDgFQTbZ+1qutY5URusqQkxNWN7fSwGEam
   a8q45/rysNPzazIFfsLrjWDwrPnDWMo1L22szSUviqWK+HjeBFskWDnoU
   hh5iX4G58J/sgOKVix4mAWX0pUvwOC9R21DE6IMALXlorBeUS9P0k21av
   cUhC3KiXrhSByZMWzoZAN+Uuz76MHQUJ4oUGpp73nwlh1OJbWkFCuxzFD
   g==;
X-CSE-ConnectionGUID: ZaH7NWf3RfCM13pcl6hFTg==
X-CSE-MsgGUID: EYgjJnLRQ3yKrDhDudwcPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="168433"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="168433"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:49:28 -0800
X-CSE-ConnectionGUID: AIgWs4U0R9exswa2psIXiQ==
X-CSE-MsgGUID: 9f9NT9USSACaPwFo3n4DSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18192871"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:49:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:49:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:49:27 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:49:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CFe/vTHuGfMaHDDOWSt/YCKb8dDy+rWlq2kYhw3LDBiA+KbMFUrrtL9EZPHPrwnt+exrsIq4fZWQphg673acPhjGT6M/boFdfv+9/kg8e+1TpKi7evLyvQb34BP9lMVMf04vdXuh7phBAG6rSeDWENpmNreeJ6JDP8ksOrFu4FijFiMElFwnwANYI4uHOX4ahO+dg8jUNmO9qn99jYQZPSd1l4x0bTb8DR585vl1M36kXfckrKipZ9h+Soboo7qaPd72Api32z0oL+r4x09yj5Y8W2tVGBPYI+uZVm6LVf+Xr7mxUKGq7zZlWxrtH1ovoW9kQAFVocIXsZjv9vzQmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3GDduEf1ti34cI8GUPl8dL9sULeHvr1iz5ucxGXDxQ=;
 b=r6Mjxuj4wSNoYLK4Q6Itkz3ZK42FRnQpstcsL3A4wKrNR3NiBrJtLH597rLIbZfKetaGyRJLS7ee8vPE3mrU9fjNN8+gNi0EcvTNQzrnep4Cirl3zWSkn33cAowojLcftI1TgyaAU4cfCn0mIOAW+Rao7TTk9C3JHC3fTBQjrvuNjE+hFvU8taE2pqzQeIJaREUdDrSC6SDREi8idA3o1sAPpidMSFoV9GF9BAohle1LmLTArX+makCdGQBLCQ7oeScprRtnH+ENlSjzWnAq/cfeTx2E/TTC05boYK30I4iuBG08p/M6fN4pX/w+w727VK7+WYTw0fS7sq6Ca0iYuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM3PPF291EF9BF1.namprd11.prod.outlook.com (2603:10b6:f:fc00::f15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:49:18 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 11:49:16 +0000
Message-ID: <61b36c55-920e-4eb2-b932-6bc6980a65d2@intel.com>
Date: Thu, 17 Dec 2026 13:49:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 06/14] perf/x86/intel/pt: Fix throttle NMI racing with
 event start and stop
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-7-adrian.hunter@intel.com>
 <sashiko-outbox-273636@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273636@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P189CA0014.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::21) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM3PPF291EF9BF1:EE_
X-MS-Office365-Filtering-Correlation-Id: e329c436-b014-4350-a425-08df5c33c71c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|4143699003|5023799004|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: iilKJxMKsJ+7KBxAFxnj3S/U1n0fMxunIOtr1/QvkxguSFn40hQhQzLUshlZws7qrglQgbW8TaGhGA/IWbNFJhM2EMsTrnxihfiT12j4loEbsiht2rtIrAHcDgJZ+PEwjVA4O1iMmn7cvfZBXDVBdoLfBSCe40mW5is/6e0duFQyUSQNxP1EVHAygWHYVWKMMoY8mIcw/ddt0TPO1G75cP3JSi4+RXMTq7S6DysWs1Jv0tAZ3xG1c/tNbqem7bItEdZPKWxbDDJ2bGqdDB9+UnLd7y7vxc9aev+BxqqCNHA/CsQPLvjNWzGLDGUbiPYGmy2HydY+WExo/5yPZlHAscZf5U3N96XhNZC4CTxB+M989baIvc1TRAS2qo4S2Dm1mGMXUMcLMslEjlLgwqr9y3GJJzEe3MPm5Xc8AFxPoFDJ/ybDMO/Tl/4yIwE7sVWq+S4VbSjzsX8xrLu7zDy4RLZNkGPyY+zacLbfvmb8fg5Nwmyu2+2APbnHs8GTpc8luMeETw2ThqAz3w8kBazKKkQ9ce/hNaJJJCUK5/lvdT5wFSVYu9DicMxoYQapVAlw/JJGuXj5eqaTDL8zZd7JpgEuO2xLZ+1WqMYVijMrAzA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(5023799004)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aE9xb1BzditDdms2S3lNNHhLVnJFeityNC8ydXpIWG9PN09XR0pWQ3RQWHFm?=
 =?utf-8?B?K2xnUGpSeFc3MUlDN2RqbyszTW1QS0NiK0IyYkRPRUwzQ0EzYjBiNTVaMi83?=
 =?utf-8?B?NzBZSGlDckRGenczdlBZTVBnZTVYdWYrem9DeUZhOWFEaTh4TUhrdWZuMDgv?=
 =?utf-8?B?Y3ZjT0JHOXlvWDUySkZ3a3hwc2ZDbWRLWjZHNGV2Z3pVREs2VnVTQmpCNzF3?=
 =?utf-8?B?N00wZFRKU1hqbjFCRDh4dHYyUmJWeTdCQzdPQUFMQWF0UVB3ZEtsTXV0MGRw?=
 =?utf-8?B?ZGRlcEd4bTN3OGNNSEFqTEhLNlV2MnpZWVBtcVJCVm0rbmFGZ3lRcWF2bTNp?=
 =?utf-8?B?eTd2eTJoZ3VCMHpnaDVMSVNZTXFReitQU0tvZVVBK3BzeS9oWG1DbUFORGwz?=
 =?utf-8?B?cm1HSFlnQlFqTEY1TGRtTFVlVC95RFVVUGRTN0FJVEZTRENJK0pYYnhyMnpP?=
 =?utf-8?B?b1lQV2w2aXNLWmUrWkRaTkVCUFpSVFBabEVyRFh4RHYwZytadmN3aXlJSDkx?=
 =?utf-8?B?clVldmlISVRoOE1PUXlBZ1NTZVhVK01kWS9UYUs0djRHdkRsS0hINTRyS0Fm?=
 =?utf-8?B?ais5UXZ5ZnhtTzZ5SG9VN1FUT1BlK0drR2JsL2pvNjhYUy9UMHBGQ2JDQ0ov?=
 =?utf-8?B?TVY5elhUTVR6NGdDN3BHQkRmRGhVc3EwRS9IODE5N1gySGtpdm9BMEdSOWk0?=
 =?utf-8?B?TmZjT2hKQmxaalNsSmJFTDlmandSSnJQS2Z4bFJUUG9xZDZmWVpSKzhQRWFz?=
 =?utf-8?B?RVJUa1AxeUV3Q0NGVG4xbjRPbTdlSEN0TlBacG1nOTlCTFJnMGZScHBwVm1J?=
 =?utf-8?B?OURzTC83SzhDSXpkeWtZSkpodFdWdm1DaVJWaHV6V1pLSWhpYmxqOC9hRExH?=
 =?utf-8?B?dTVRVVEwWUlsb2JUcWpLRHVuVzJtWUhvL3NyalErNTlxRmowZGw3dlhmcUJQ?=
 =?utf-8?B?NDdrTmN1K21Nak9lUW1ZSWlXVko0a3NsUTIyQzVDWnZZMXRlS2s5UGw1bU95?=
 =?utf-8?B?SkJaMGFCYm5hV3Jwb3BPVkdjMnZZWnZuVXBsSmZFL1dQZ0dlckQ2YklTU3ZT?=
 =?utf-8?B?YzdFc0FwU2NPeHN1WDlqUTkyODgvcFlGL3lvc0o0SlVzVDJCOWs4NFpaOVIy?=
 =?utf-8?B?blhJVnorcDllMTJKWUV2d1VVdWUwYkQwcEFqN2o0RE1EWHlJQ2FhdWo2a2pm?=
 =?utf-8?B?dWREZmpJM2RIVjlWZ3ZUYnl4U2NqdERMNGg2QVIvQ2ZvV3VMVmowekd1aEZR?=
 =?utf-8?B?M2twN2dNZmFuWXNIQ1RTNTA0MDVyc0swSkdEc2tqZXFWV1BPWkl6S1dqUUl6?=
 =?utf-8?B?bzZEaGJBMktmRWZXR2FRRkZkd0pVUFRwck5obEZIYXh3dGs2bDV2ZmJ6NkVG?=
 =?utf-8?B?RkQ5Sm1kVW5DY2hKQXFuUVBVNnBhcjR6aUd4WWdUYWVXSFJOaXNDMS8xQmo4?=
 =?utf-8?B?TUl5YXNQTHBPanRpVW1zNnRZakVtK253ZCtyVFBLRnE2RUlrUmluUDRXMFhr?=
 =?utf-8?B?TFdRZDdid0pSQUlOZlFDZjNvaW1QbWZOZWJWYy9ObmMrdGtsNWk3c0VrYTFs?=
 =?utf-8?B?L3ZTZjdZc3Uva08yWlp6L2RWb2VyTUdreGNWc1A4SndReUtyUnByWnladDI5?=
 =?utf-8?B?OWlVMlBYakRMTHZyTmt2VVRaekUzeFRURE11cVV5a3VDd1UybU9OeWNycjcy?=
 =?utf-8?B?bFpvc2F2NW9UcHF1blFsdG5LUmFicVp6QUUrSlRmVmZraTRHVDJLdW1jc0hu?=
 =?utf-8?B?S0ZaVG9xRnJhK2YzZkJEOVo2dGtQU2FVbm1QdUNKZDcxa2x1V3JocmU0d21L?=
 =?utf-8?B?YXY5cFYrVHR2enIyS3pRVVRjdy9ScFRtakZ4YzFqbkg3MFZmQnVuWCtVbEwz?=
 =?utf-8?B?S3NVa2M5RWxxSUxvekZCeTVnbmx6aE1oNkQ0RGVERHhPVWJVVE9DbFJQVnNF?=
 =?utf-8?B?KzV4QjJ2dkhlYUV6TWxzVXFJOENxWDFybEYyL1hXdGtuK2FlcGt6Nm5vck92?=
 =?utf-8?B?VEREMHNsVGdxVGRWUS9WQ3h3bTFmWnRKT1hmWjYvMFBWYnB4YUZsejNoaFUw?=
 =?utf-8?B?MXF3ei9FVzRWd3h1VE9KZTVma2pEbUhPeFJScUJQQjE0TGMrMnV3NytIM3VZ?=
 =?utf-8?B?aFJhdEh5alBUV2NVV3BkMTZCSCtPYzg4aHNsV3ZMdVhaMysvQy9YMjNtTThQ?=
 =?utf-8?B?eGZhQlRXWS9nS0lBYncwWlNRSitoVEI5dE81ZTBySzVid2hIL2lxM1RzcUxl?=
 =?utf-8?B?NFlYT0xRdGM3VzhjcC9OcitUUGY5S3N5M0pPcTFtUytIWnMwNnpUUVF4NitF?=
 =?utf-8?B?Q09TNmk4MWY4MEdMSHBjdXNLcXhBWGN1OGdET05HSUo1ZUNDZVFrUFYrSFRn?=
 =?utf-8?Q?bPDEfYh9w4AjGiBo=3D?=
X-Exchange-RoutingPolicyChecked: MbUFeEbM90oh8+0VGGawV03g0HygOiTdl+Q0d1o13FBIA1rl35onFt2bN21qAq9xu6D1A8fdE1FpVwwVJUzkr9lykwCmS2QxGTWDFuyPAYo6dy5/XsVYQUyc3iJNCetxTqrfMY8UR8yi1XMIQp57t/hpe2/TpU+WQheS1uzEPoeJmnlzBvt9bbQijTcwIB6q5gXn2bOQzxAhnILy/F8mrcDjIpr+E5/v8AciS0ZqPniTIwA4myFa3fuLLs9473Y4iiSWss3lvFRIczdz4bbvO7FeyKlVtTNooyitAuqa6D3Q7WnGxPBjTlm+FVF3fUUccCD4dLD3iy8iK3UF+/wmeg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e329c436-b014-4350-a425-08df5c33c71c
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:49:16.6435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m/2z+0EEPzukEF0cpG02L8NeBc1NhNUcrcybQXV0nV+ZgArQXRsdxTrZLCkxCmLJvumRbSjBK0gybsw2/RqyKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF291EF9BF1
X-OriginatorOrg: intel.com

On 16/12/2026 20:07, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/x86/intel/pt: pt_event_start() drops ToPA PMIs on
>   already-running event
> - [Medium] perf/x86/intel/pt: pt_event_start() leaves
>   pause/resume_allowed set across start
> --
> 
> commit 801351e2887b205d038f4a00a05d0403ad85eae1
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/x86/intel/pt: Fix throttle NMI racing with event start and stop
> 
> This commit clears pt->handle_nmi at the start of pt_event_start() and
> makes pt_event_stop() return early on a throttle without PERF_EF_UPDATE
> when pt->handle_nmi is clear, so a throttle NMI cannot race with an
> in-progress start or stop.
> 
>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index a2386f62fabca..9ec21b4cf2c30 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
>> @@ -1670,11 +1670,21 @@ static void pt_event_start(struct perf_event *event, int mode)
>>  		return;
>>  	}
>>  
>> +	/*
>> +	 * Starting the event is not NMI-safe, so clear handle_nmi to make a
>> +	 * PMI or a throttle do nothing until pt_config_enable(). handle_nmi
>> +	 * is not always clear at this point, for example if the event is
>> +	 * already running.
>> +	 */
>> +	WRITE_ONCE(pt->handle_nmi, 0);
>> +	barrier();
>> +
>>  	/*
>>  	 * Re-start subsequent to a call to pt_event_stop() without the
>>  	 * PERF_EF_UPDATE flag. Absence of PERF_HES_UPTODATE indicates that
>> -	 * perf_aux_output_begin() has already been called. This path can
>> -	 * come about only in snapshot/overwrite mode - see pt_event_stop().
>> +	 * perf_aux_output_begin() has already been called. This path comes
>> +	 * about in snapshot/overwrite mode - see pt_event_stop() - or if the
>> +	 * event is running when it is unthrottled.
>>  	 */
>>  	if (!(hwc->state & PERF_HES_UPTODATE)) {
>>  		hwc->state &= ~PERF_HES_STOPPED;
> > [Severity: Medium]
> Can clearing pt->handle_nmi here permanently drop a ToPA PMI on an
> already-running full-trace event?

[...]

> Because intel_pmu_ack_status() has already cleared the overflow bit and
> the !(hwc->state & PERF_HES_UPTODATE) path does not call
> pt_handle_status(), the PMI is never redelivered.  This drops consumer
> wakeup and ToPA marker advancement, or leaves RTIT_STATUS_STOPPED set and
> stalls tracing until the event is stopped or scheduled out.

A PMI can be dropped there, but it is extremely unlikely and only
costs trace data, so it does not justify a new version by itself.  If
there is another version, I will make pt_event_start() return early
for an event that is already running.

AI Overview:

pt_event_start() clears handle_nmi while it works, so that an NMI does
not act on a half-started event.  If the event is already running,
tracing is on during that time, and a PT PMI that arrives then is
ignored and not delivered again.

What matters for the importance:

 - The window is about ten instructions, and it exists only when
   pt_event_start() is called for an event that is already running.

 - That happens in two cases: after a throttle that was ignored
   because it interrupted a start or stop, and after the address
   filters of a throttled event are updated, which restarts it before
   the unthrottle starts it again.

 - The result is lost trace only, and mostly flagged.  Either the
   wakeup of the consumer is late, or tracing stalls until the event
   is next stopped, when the data is flagged as truncated.  It is not
   permanent.

 - With the proposal to throttle a group from an irq_work:

   https://lore.kernel.org/all/20261215064712.2176-1-john3@mailbox.org/

   pt_event_start() is no longer called for a running event, so the
   window goes away.

AI Analysis:

The window:

  pt_event_start(event, 0)                 event is running
    WRITE_ONCE(pt->handle_nmi, 0)
    <NMI> ToPA PMI
      intel_pmu_ack_status()               status bit acked
      intel_pt_interrupt()
        handle_nmi is 0                    returns
    </NMI>
    hwc->state &= ~PERF_HES_STOPPED
    pt_config_enable()
      WRITE_ONCE(pt->handle_nmi, 1)

How pt_event_start() is called for a running event:

  - A throttle NMI that interrupted pt_event_start() or
    pt_event_stop() is ignored, so the event runs on with
    hw.interrupts at MAX_INTERRUPTS.  The unthrottle at the next tick
    calls pt_event_start(event, 0).

  - __perf_event_stop() with restart set, used when address filters
    change, calls ->stop(event, PERF_EF_UPDATE) and then
    ->start(event, 0) even if the group is throttled.  The unthrottle
    then calls ->start(event, 0) a second time.

Effect of the dropped PMI:

  - PMI from the INT-only entry (the wakeup marker): tracing
    continues, and the wakeup of the consumer is missed.  The next
    PMI is at the STOP entry and is handled normally.  Data is lost
    only if the buffer fills before the consumer reads it, and then
    PERF_AUX_FLAG_TRUNCATED is set.

  - PMI from the STOP entry: RTIT_STATUS.Stopped stays set and no
    packets are generated.  The next pt_event_stop() with an update
    calls pt_handle_status(), which clears the bit and sets
    PERF_AUX_FLAG_TRUNCATED.

With the group throttle moved to an irq_work (v7 of the proposal, not
merged):

  - The irq_work cannot interrupt pt_event_start() or pt_event_stop(),
    which run with interrupts disabled, so a throttle from a hardware
    event is not ignored.

  - Patch 4 of that series stops __perf_event_stop() starting a
    throttled event, and the unthrottle starts only events that a
    throttle has stopped.

Fix, if there is another version (untested):

  Before handle_nmi is cleared:

            if (!(READ_ONCE(hwc->state) &
                  (PERF_HES_STOPPED | PERF_HES_UPTODATE)))
                    return;

  Both bits clear means the event is running: a snapshot event
  stopped without an update has PERF_HES_STOPPED set, and every other
  stopped state has PERF_HES_UPTODATE set.  For a running event,
  pt_config_enable() only writes values that are already set, so
  nothing is lost by returning.


> > [Severity: Medium]
> Should pt_event_start() also clear pt->pause_allowed and
> pt->resume_allowed alongside pt->handle_nmi?

[...]

> pt_config_start() only rechecks PERF_HES_STOPPED after the wrmsrq, not
> event->hw.aux_paused, so hardware tracing stays enabled indefinitely while
> aux_paused is 1 and subsequent aux_pause overflows are skipped.
>
> Leaving pt->resume_allowed set while pt->handle_nmi is 0 also lets a
> PERF_EF_RESUME NMI call pt_config_start() before handle_nmi is restored.

The window is there, but clearing those flags would not close it, it
is not caused by this patch, and the result is harmless, so I do not
plan to change this.

AI Overview:

A pause from NMI context that lands in the few instructions between
pt_config_start() checking whether the event is paused and it turning
tracing on is missed: the event is marked paused, but tracing is on.

What matters for the importance:

 - The outcome does not depend on pause_allowed.  With pause_allowed
   clear, which is the case on every normal start, a pause in the same
   window ends in exactly the same state.  So clearing the flags in
   pt_event_start() would change nothing.

 - It has been that way since pause / resume was added.  This patch
   does not change it.

 - The result is one missed pause: tracing runs through an interval
   that should have been paused.  That is extra trace, not lost
   trace.  It corrects itself at the next resume and pause, so it is
   not indefinite.  Nothing else is affected.

AI Analysis:

The sequence in the review, with pause_allowed set:

  pt_config_start()
    aux_paused is 0
    <NMI> aux pause
      aux_paused = 1
      pt_event_stop(event, PERF_EF_PAUSE)
        pt_config_stop()                   TraceEn = 0
    </NMI>
    wrmsrq(MSR_IA32_RTIT_CTL, ctl)         TraceEn = 1

The same NMI with pause_allowed clear:

  pt_config_start()
    aux_paused is 0
    <NMI> aux pause
      aux_paused = 1
      pt_event_stop(event, PERF_EF_PAUSE)
        pause_allowed is 0                 returns
    </NMI>
    wrmsrq(MSR_IA32_RTIT_CTL, ctl)         TraceEn = 1

  In both cases aux_paused is 1 and TraceEn is set, in IA32_RTIT_CTL
  and in aux_config.

What pause_allowed is for:

  pt_config_enable() sets pause_allowed only after pt_config_start(),
  so that a pause's pt_config_stop() does not run in between the steps
  of the start.  It does not make a pause in that window take effect:
  pt_config_start() checks aux_paused before the WRMSR and only
  checks PERF_HES_STOPPED after it.

Recovery:

  - A further pause does nothing, because aux_paused is already 1.

  - The next resume clears aux_paused.  pt_event_start() finds
    RTIT_STATUS.TriggerEn set and does not start tracing again, which
    leaves a consistent state: not paused, tracing on.

  - The pause after that works normally.

The resume_allowed point:

  When pt_event_start() is entered for a stopped event,
  resume_allowed is already 0, cleared by pt_event_stop() or by the
  PMI handler.  It is 1 only if the event is already running.  A
  resume NMI then calls pt_config_start(), which sets TraceEn, and the
  interrupted pt_event_start() sets it again.  That is harmless.

A fix would be to check aux_paused again after the WRMSR in
pt_config_start() and turn tracing off.  A resume from NMI context can
then land between that check and the write, which is the kind of
interleaving discussed for the rollback in patch 5, so it is not a
simple change.

