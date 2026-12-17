Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510105;
	b=1Dt0JR2hrZnHpo44vhrHHEfzgX/+zrR25o+1TL82NC5onNrsIxIUZr0urda4ddWhEsCU
	 35HNK79N+U1Tlok4bXSAQu6zkKOwWDwD0BmVREy0mtQLw0Cqqt2SQ9HIrnZiDU9C3kcXq
	 bzaK0TaQjHVeYxpmQFOrrluAfVXKutNNRy/oQ2KunWizc0UDTt4OZkiKoGBLkcbpEQz9S
	 Zu7JPQPxA1ZFdQX/gAbzFyYH17Qtvcvn491v9x6HnHVQtbjIz1/UsFzywWGOUHYQTW1z0
	 2gWqnECXk3EQIeuKpe2x9vGSA0XnS7qnI8jMgZvItPrKtcTmCovjZ+gE+p1xR7+/Mfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510105;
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
	bh=C9u5Go3ptSH5V55jqchMb6/tiOKWlAc7pHM4HcR1lFo=;
	b=VLMY1sRgZ1pVJiAymPzTXhsF2T8ncQoefWqhE6rW2pWSYKCmXGM3hddFwVMxAa5efqh4
	 JaricG0JMUtHT7bErlNaO6DnZdK88QuaNk1fHBHHllPdEv0SCSWZ7zKihnZM4UguIlxU9
	 /JQ6PNpuu1HSomow/jMtHneOe9ePXWWTCR/tdxlZWkugRDykDN5Z8iwXSyCwfr20JSCih
	 71g3HcHjuagTo2glRZJVATyfZ/kvmKldLeyo+QZKyQNA+PC1fybZtFNKg55JJtxThY+tT
	 qNXa/bkbfHqeUbdAAlTrAch0+Ok80dWGBTHrOMPG8yBxqAK3tpmnmm1T4SBinPQjfeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VRbGZq8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75D2606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 12:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VRbGZq8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797510104; x=1829046104;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=C9u5Go3ptSH5V55jqchMb6/tiOKWlAc7pHM4HcR1lFo=;
  b=VRbGZq8B2HN3kVuOLEs2ZGUtSt7W5DuMjAfVkJSY4by/ID5DByLRP1d9
   wP/OAaPDZqYm+xK9mW1PWGdC44+hYGmwkXyYChjt7z8pA67TQAKf23MRb
   3XWp2TMjl63y4YdDi5nIXEqA87bYF3iSNSfUP3Hu8hTnNUEMqgSf22PKw
   0SjMDssbNXYc2HFMg4aUhcGCyZ/R19L6ElrGpz2mQNcrjCAazbVIg5ykK
   cdrAhziK6FX+sroFyKHvl3I749K7rdxkSVL1Ohkrs8DZqGgr6Ma4sCmwl
   gv9K0loQ+D3BieMp7Jn5MajThz+H4R9zbrquaA6kgubMjCMkTTpemLbEW
   w==;
X-CSE-ConnectionGUID: diQYHAx7Ss650RjTrMNQKw==
X-CSE-MsgGUID: eHkVLX68TGeoNjj2vbC8nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6657669"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6657669"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:21:43 -0800
X-CSE-ConnectionGUID: faXfGT3yTzacWzxNb2d7JQ==
X-CSE-MsgGUID: 0NCKIPuwRJ270PlHFEj/xA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17907306"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:21:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:21:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:21:42 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:21:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sFXjd1OBhMfNsvQChu9dH1ArmetmayDwBWMpU9AmgQlTJnXkgMvVwVmLecDmTsniEVN/mZdLPUDBM7RFMJDywbHhcSirCBKr2PacrDC8uL2iSiBZ29rVVvqqRpdhGUJSN7kq4QS9sOFndn64o1GUfiQIWbop9wVx8uPNyVvDIbz7UxLBpxSwmYDAeZBg9m1qQyanJd7r3JNUb8hIy4/dX6VNht/Mre9b5ic4t1ftEf8MGQ6FLSBaJ6Y5tYNdds16mg+g0wfJ499eC9cZlBm7MwrzXMcE3uQLfGoDQ0sSK+fH5aRdNmfn1dShNH37wTddBdek0Q0L7BF/H2Yr9D5zwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9u5Go3ptSH5V55jqchMb6/tiOKWlAc7pHM4HcR1lFo=;
 b=NAp7nsrs7t5AdwP/LDDJK7zq4P1FydzmjDGBiCCknPAcGxP7wto0FFP+ej826UFL2lu+k7oPxZNRdKSoP2zoQSueuD0l3q4fGm0dR/jD3LQPJ/Wdb8B56YiMPFCj633fcYz7ov5bHtiyAYTmbcgEWJbBFQw2XNLB3ZTdKnJEN+DqUkaDIq7cl4NXsznX8fRn6kq24KnkZNHYWquscBWXFm1/uWSOpUCXoPuby6z43bV7fgOEfvHCZBIzc1TLkRutil6mZTAzNaQkjs9A59G/PUSawj+ia2aOSdf9I2xO+8SDPNM8kujZG8+lHh1fGm4cnEFmEcnMDEeyB53OtkzhAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by CH3PR11MB677380.namprd11.prod.outlook.com (2603:10b6:610:363::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 12:21:40 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 12:21:39 +0000
Message-ID: <f634fc56-8b40-4d84-a53c-68577cd20301@intel.com>
Date: Thu, 17 Dec 2026 14:21:35 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 13/14] perf/x86/intel/pt: Stop and restart the event
 across syscore suspend
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-14-adrian.hunter@intel.com>
 <sashiko-outbox-273640@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273640@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0140.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::23) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|CH3PR11MB677380:EE_
X-MS-Office365-Filtering-Correlation-Id: db608842-9351-4270-dc48-08df5c384d6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261022115727099003|11063799006|56012099006|4143699003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: xv6fE9uCoLQrt4WYaX4kAsqvTUPyeTY89UYPJtlm3z6K9SZa9bBAHxmVy/8dd0/AaOFh1i8f0iFTTiDW1SZ2gdXh/6r/vL3zzCPmOCO0iZTEZLxEI9DYjhTlsv4/jbjQp8a/gkc9L2a0r4FpcjA0dRzf0a3d0Cf/5vny0CKQsAP7dXfoRN0Droyf3e0urlNZvlrpmde7rW095L2HgVanWMb2FEYK2MlQ6wDHmKE9jjMvzlQz9xSnfTpXhjInaHv9MTaWKy+qU295t9+FdxrbysN0cCFxluBwSHDnEdz8hLYvxBqr2SXzfylVlAMrQ1l6KeQwaa5MLbSHXepZ2d9HteAAwTqf9tZATCiaai9wYHlrm0YQHLORx2LB+KHwzU27fI9smGw7mHv2nHzjqJ2Rh8KkT3dun9R8PS4PamLZK4TvORKJEO7zFmduDino31uwS6rpvtCLZa8Fwoz7n3GDupDBMNpJR1dt0eXbPG8u60ZwVLflnPN1mGyltUYHpxiUO6g6n6phRfy+QMKQjCRiAcjtSHN0mkjGJFDRH+DeBjmxIhwZoQg1YuLLn5OCB9sygt+bPDIPIyFR/XGzzu1XedrOGNyfh68feIQtWgJQYSI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022115727099003)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3QrYUkrVWdJdldwTlBGY20wODd4YVR4SlloY2wreGQxRS9pVG90amVHbVRQ?=
 =?utf-8?B?YjB0SUNCN1ZZa085QmlqY3Z0RFUxeDA5SEF5VTV3Z0YzZzRaVGZMQWFpbDNC?=
 =?utf-8?B?ZkRFaGc5NTc3YXZ5UnpIbk5VVVQ2YzNkZjk2NTRkTmVqYWhvOFNTNTlOWU96?=
 =?utf-8?B?ZnZndmlzM3dqQUJuRXlZV3FNOGQ1aDRDaDVEVVYvdzdDT0JlUVp3WE9wQmRq?=
 =?utf-8?B?cGZERFl1YUJLbjFOdnFKL0kwazVvVElVSTFGQkFDVVN5RjhQaVdvUmFTTkJC?=
 =?utf-8?B?Q2VObGpnT0NBQnhBcGNidmY5SDlQR0VaaFN4ZDM5cDhrSkIxUjZGZlFEYk5j?=
 =?utf-8?B?K1FlOU9jOW5rb1dKdlAveEVBMXFnb080a1hRd3FXVjZnRVhmMHljM3JQNW1l?=
 =?utf-8?B?MFJlWTVOUzRmcFRkdHNoQWtwRW9ocnVDWGJRZGhUSGF1Z09RUDdGYVdVUUZF?=
 =?utf-8?B?Y2tUd0ZseEsvNENWak1McEpEdno5TTdya2lpeklWZ1VqejV0TXExYWorVE9h?=
 =?utf-8?B?UEVSc0I0WWRRTy9OUWFhcys0R2g2UURGYUU5emNzKzVaQWN6UXc0NlJFTkNN?=
 =?utf-8?B?emVXRGhIOTVTN3Z0UTQ5eDg4MmFSbktEUWlnUS9WOUFYbFJ4b2o3WjljV0Ny?=
 =?utf-8?B?WGROWGdRRDh3dWJINVlhOE4yZjhxYmhZNWhNVUNQaE9VeGlZUWRXKzJ3Wnlr?=
 =?utf-8?B?LzMwSUVFNVpsMFE4a0R4ZEZ1ZlRqbzBDNWR2d3hTQkVzdTlZakFaM3ZQdEJO?=
 =?utf-8?B?cC9JQkZBYVFoMHdIRVV5UHBDYTJsWGJtMzFKS1pCQ3FJcTRaWWFvRzljeFpG?=
 =?utf-8?B?S3ZIYm1aQzltOXJkZGdNc2RMb1R3eHJsbTFiSjM0T1JVWWF5SmZZUEErTTZB?=
 =?utf-8?B?YXBuYVRTbHF5QnBwOGt5TTJxNjZtSU5PMVBjRElvQ3VFSnc3UW1HbE1XVW1n?=
 =?utf-8?B?bUpYMW1NNEd0UDN1M1h2RkovOVhrOXQ3aFllY210NS8rYkFpVnlqVExOUElR?=
 =?utf-8?B?ZVErSmFkdnpDWnJhcDYvNUxPZ0dQOW11RXRSRXZYR1p5cHkyeDhaNW5jV1h3?=
 =?utf-8?B?WGViYis3dHZ2QkowWTVFK0VaSWtYbERjZjlGZmVzTWk3cHYrblpQRFRWdHpP?=
 =?utf-8?B?RUxiMWR5ZVlxODRDSlVubzFNNE13ckM4OFFGZmFNSjdBSDN4ZzBBaUVySDdw?=
 =?utf-8?B?T3lxYnhEZ3lDc2JNKzhnS3pxK1RZay9QdEt6ekRlR0xLOWcyVFg5Zi9rRnZO?=
 =?utf-8?B?bTVEZDIwOHFjWUhJQlZpVU5pUHJ0NUhEM016OE9OZnhENngrL3JjK3ZSd2V5?=
 =?utf-8?B?aTZwbjloQlJhTEZzVy9LWVRaZTF2VU55NTlSWkVMWDlhbEpVc29kMUpLdWlp?=
 =?utf-8?B?OXNrVUsxRHlGaUZOc3ZvZkZCRUphbzYvMlFObCtETFdzK0JtYXM4eEt3K0lK?=
 =?utf-8?B?dWZUWjNTeE1iZVloZmUxWU90cTRVRy8vY25HMWt0OERIWkkzRExnN3J2WFBj?=
 =?utf-8?B?Y09JYmZsenlDODhabm1lc2piR0p1YXY0WmVpREIwaWJ4ekhGaERoSHVWWUZy?=
 =?utf-8?B?Rm1jTFY3K0twQ3lwUkRRbks3Z0NVc2FwNzgrbkJMNHAxdkxoL245bFJTdjJK?=
 =?utf-8?B?ZEJlSkFpVnNramF1ZEhNV3hhdjFRR0dXM1hmdmNKTkNKWmhVUFJNQjFHRHZk?=
 =?utf-8?B?OUVaQWNyejBkU01CcW9zRlNjT3h3Ylhxb1hrMFd6WUE0NFhjc0RpOW8raVd6?=
 =?utf-8?B?dUI3WmYvd2xhNWlaRENYMllnVi9zbXFlOXE4akRZaUtZaE5zOEFkZVdCRTlW?=
 =?utf-8?B?d2RRREVZOHpCQVZ6dld6a1J0UUMxV2gxaVlybmxlTm0zcWNMRWtjRWJmRVB4?=
 =?utf-8?B?UTFsMXhzWXdPRkkveWRoNVFoT2wwdDV0clZmUjRZcGhWUG1PNGN2QThzczR2?=
 =?utf-8?B?N3dmL2F5eExRM0JDM1RqM05Lb0UrbE1FMW12YUxHU3VYT2hvNkNoRnAvMHh6?=
 =?utf-8?B?YnF2cVg5VmpxbnVuTjNYNUFyeDhhUVdBdmhQQWxSVHA5dXVwWkRsdVU3VzJT?=
 =?utf-8?B?K3FWUUtvVTZ5aEsxaDR0WXJFTUI2WWhwejVRbG9Ld1dyNDJYeURYY2ZLUlc0?=
 =?utf-8?B?cGpEL3Vob29ob0pwYzBUWTBCa1RuZlR3WlRwTkZ2VTNHTW9MeEY4cTMwNEhH?=
 =?utf-8?B?R3kyVHdyTEdoTHRmVWNsUVNRbTRnSGhhY1NSQ1NsWjNpc241SFdyYTNYVEZv?=
 =?utf-8?B?UEJobE01UFliZUhSajJuUjZxazNQU052MG5lSDRIRFhTYThRTUZBdHNMK01L?=
 =?utf-8?B?Sm1iNjNvczhpQ1RERWJnWHFWMDFEM3cxOHlBeXNBcy9LN0dTNmJCbThPdDRF?=
 =?utf-8?Q?BpAvRN+ArJaWPeoc=3D?=
X-Exchange-RoutingPolicyChecked: QfB7PVZSZY4VYV4zdDPwUPq8/XgkqS7Tx/usCh/v6pY+2mA2l5g1DaB9SnYBKTocAjJsW5BxWN4DV2PNfsd0n3GqzvH3JjroEHCoHMI9dP3+l0a7kcxw25kFrQhQz9nQvZppQle/7gAz4LkgGcE+AA/CzmixYSnVJb3TfjdxAKtBtUFLcRlXuXSjvOc8/vqrcoxxezwFbJdHNEtdGuN8e83eK/O7XWa2bgHJt4XgbjV45t0xX+mr+Ln+ip3c+M6gB3dCfm8bzw24DfdB1Mvizy5/QIkgfzVJ0yCuvqY1KdhqRgGu/HjqWCfNoy3LsKltEhaIXOt5AKwIVFfumw693w==
X-MS-Exchange-CrossTenant-Network-Message-Id: db608842-9351-4270-dc48-08df5c384d6e
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:21:39.8705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LPaT8AvEW0a8cGG0UiPpHzCnGC82q9HNw2vvAKr8HTXUa60HqtU3Tf6fynTmx2IHPgfwH+kZI9PeL68M2CbAdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB677380
X-OriginatorOrg: intel.com

On 16/12/2026 20:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/x86/intel/pt: NMI PMI and throttle race across
>   pt_syscore suspend/resume
> - [Medium] perf/x86/intel/pt: stale cached MSRs in pt_syscore_resume()
>   without reset
> --
> 
> commit 7e4de7f1e74fea5d6124d851c48ef65772b4616b
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/x86/intel/pt: Stop and restart the event across syscore suspend
> 
> This commit adds syscore suspend and resume callbacks to stop an active
> Intel PT event on the remaining online CPU before suspend and restart it
> on resume so its MSRs are reprogrammed.
> 
>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index 41ef215ca4cbe..9e1311828ae9d 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
> 
> [ ... ]
> 
>> @@ -1978,6 +1979,54 @@ void intel_pt_reset_cpu_state(void)
>>  	}
>>  }
>>  
>> +static struct perf_event *pt_suspended_event;
>> +
>> +/*
>> + * For S3, hibernation and kexec jump, the CPU that stays online may lose its
>> + * Intel PT MSRs. Stop its event while they are still valid, and start it again
>> + * on resume, after perf_restore_processor_state() has invalidated the cached
>> + * MSR values, so that the MSRs are reprogrammed.
>> + */
>> +static int pt_syscore_suspend(void *data)
>> +{
>> +	struct pt *pt = this_cpu_ptr(&pt_ctx);
>> +	struct perf_event *event = READ_ONCE(pt->handle.event);
>> +
>> +	if (!event)
>> +		return 0;
>> +
>> +	/*
>> +	 * Restart only a running event. A throttled snapshot-mode event is
>> +	 * stopped but still has its AUX transaction open, so end that too, and
>> +	 * leave the restart to the unthrottle, which then does a full start.
>> +	 */
>> +	if (!(READ_ONCE(event->hw.state) & PERF_HES_STOPPED))
>> +		pt_suspended_event = event;
>> +
>> +	pt_event_stop(event, PERF_EF_UPDATE);
>> +
>> +	return 0;
>> +}
> > [Severity: Medium]
> Can an NMI race with pt_syscore_suspend() and leave pt_suspended_event
> pointing to an event that should stay stopped or throttled?

[...]

> Clearing pt->handle_nmi with a barrier() before checking event->hw.state
> in pt_syscore_suspend(), and skipping the restart in pt_syscore_resume()
> when event->hw.interrupts == MAX_INTERRUPTS, would close both windows.

The windows are there, but the outcome is harmless, so this does not
justify a new version by itself.  If there is another version, I will
clear handle_nmi before checking the state, but I do not plan to check
hw.interrupts.

AI Overview:

pt_syscore_suspend() notes that the event is running, and then stops
it.  An NMI in between can stop the event first, so the event is
started on resume although it was stopped by something else.

What matters for the importance:

 - The window is about ten instructions, once per suspend.

 - Starting such an event is harmless.  If a PT PMI stopped it
   because there was no room in the buffer, the start fails again for
   the same reason and the event stays stopped.  If a throttle
   stopped it, the event traces for up to a tick while its group is
   throttled, which is extra trace only.

 - The driver already copes with both: an address filter update
   restarts an event in the same way, whatever stopped it.

 - With the proposal to throttle a group from an irq_work:

   https://lore.kernel.org/all/20261215064712.2176-1-john3@mailbox.org/

   the throttle cases go away, because an irq_work cannot run while
   the syscore callbacks run.

AI Analysis:

The window in pt_syscore_suspend():

  pt_syscore_suspend()
    PERF_HES_STOPPED is clear
    pt_suspended_event = event
    <NMI>                                  PMI or throttle
      hw.state |= PERF_HES_STOPPED
    </NMI>
    pt_event_stop(event, PERF_EF_UPDATE)
      WRITE_ONCE(pt->handle_nmi, 0)
  ...
  pt_syscore_resume()
    pt_event_start(event, 0)

PT PMI that cannot open a new AUX transaction:

  pt_event_start() calls perf_aux_output_begin() again.  Nothing has
  consumed the buffer since the suspend, because user space is
  frozen, so it most likely fails again and the event stays
  PERF_HES_STOPPED | PERF_HES_UPTODATE.  If it succeeds, tracing
  continues with a valid AUX transaction.

Throttle from a hardware event in the group:

  - In the window above: the event is stopped by the NMI, recorded
    as running, and started on resume with hw.interrupts at
    MAX_INTERRUPTS.

  - After pt_event_stop(), until lapic_suspend(), and after
    lapic_resume(), until pt_syscore_resume(): the throttle is
    ignored because handle_nmi is clear, and the event is likewise
    started on resume.

  In both cases the event traces while the core considers the group
  throttled, until the unthrottle at the next tick calls
  pt_event_start() again.

The same state already arises without suspend:

  __perf_event_stop() with restart set, used when address filters
  change, calls ->stop(event, PERF_EF_UPDATE) and then
  ->start(event, 0), whether the event was stopped by a failed PMI
  or its group is throttled.

The suggested fix, in two parts:

  - Clear handle_nmi, with a barrier(), before reading hw.state.  A
    PMI or a throttle after that does nothing, so the state that is
    recorded cannot change before the stop.  pt_event_stop() with
    PERF_EF_UPDATE does not depend on handle_nmi and still calls
    pt_handle_status().  That closes the window above.

  - Skip the restart if hw.interrupts == MAX_INTERRUPTS.  That makes
    the driver depend on how the core marks a throttled event, which
    patch 1 of the throttle series changes, and what it prevents is
    harmless.


>> +
>> +static void pt_syscore_resume(void *data)
>> +{
>> +	struct perf_event *event = pt_suspended_event;
>> +
>> +	pt_suspended_event = NULL;
>> +
>> +	if (event)
>> +		pt_event_start(event, 0);
>> +}
> > [Severity: Medium]
> What if syscore_resume() runs without perf_restore_processor_state()
> having invalidated the cached PT MSR values?
>
> Callers like xen_suspend() in drivers/xen/manage.c call syscore_suspend()
> and syscore_resume() without restore_processor_state().  If the hypervisor
> resets the PT MSRs across suspend, pt_config_buffer() sees matching cached
> pt->output_base and pt->output_mask values and skips wrmsrq().

[...]

> Calling intel_pt_reset_cpu_state() before pt_event_start() here would
> cover all syscore callers.

That cannot be reproduced, because Xen does not offer Intel PT to
guests, so it is out of scope for this patch set and I do not plan to
change this.

AI Overview:

The concern needs a caller of syscore_suspend() and syscore_resume()
that does not call restore_processor_state(), on a system where the
Intel PT MSRs are lost in between.

What matters for the importance:

 - xen_suspend() is the only caller where that could apply.  The
   others either call restore_processor_state(), or keep the CPU
   state, so the MSRs and the cached values still match.

 - Xen does not offer Intel PT to guests.  In a Xen guest the feature
   bit is clear, pt_init() fails, and the syscore callbacks are not
   registered.

AI Analysis:

Callers of syscore_suspend() / syscore_resume() on x86:

  - S3: do_suspend_lowlevel() calls save_processor_state() and
    restore_processor_state().

  - Hibernation, creating and restoring the image: both are called
    in create_image() and resume_target_kernel().

  - Kexec jump: both are called in machine_kexec().

  - APM suspend (32-bit): both are called.

  - ACPI S1 and APM standby: neither is called, but the CPU state is
    kept.

  - A suspend or hibernation that is aborted, or a platform enter
    that fails: the MSRs are not lost.

  - xen_suspend(): neither is called.

  Where the MSRs are not lost, the cached values match them, because
  pt_event_stop() reads the output MSRs back into the cache at
  suspend.

Xen, checked in its current master branch:

  - xen/include/public/arch-x86/cpufeatureset.h:

      XEN_CPUFEATURE(PROC_TRACE,    5*32+25) /*   Processor Trace */

    The feature has none of the attributes 'A', 'S' or 'H' that make
    a feature available to guests, in upper case by default or in
    lower case by opting in.

  - xen/arch/x86/msr.c: in guest_rdmsr() and guest_wrmsr(),
    MSR_RTIT_OUTPUT_BASE ... MSR_RTIT_ADDR_B(7) are listed under
    "Not offered to guests", which ends in a #GP.

  - xen/arch/x86/hvm/vmx/vmx.c: Xen uses Intel PT itself, for
    vmtrace, where an agent outside the guest traces it.  The guest
    does not see that.

Also, under xen_suspend() the other CPUs stay online, and neither
intel_pmu_cpu_starting() nor the syscore callbacks run on them.  So
if a hypervisor did offer Intel PT and reset the MSRs, the suggested
call would cover only the CPU that runs the syscore callbacks.

