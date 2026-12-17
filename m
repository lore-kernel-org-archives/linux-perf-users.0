Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511191;
	b=p9jSbozzsixVZPEIJbKe1Ar8NTUGYHG30m/+RKIHAXu6oMh+DWDWXZhcg8a7bKITxlah
	 0WDGuIUSqR8ELR3fgKEA5K/mLTM3BE8yG781D23oNVDJNSZDPRw4+Xp3zQUn53FOM5rl1
	 yIa0TMaHg92CpsKEzvrAB9LQ7PQ8W+MEPsQYu4CbKCM9WODUqCB+bxuTr5qrP4WiZ1EhV
	 2iDnEMnfqOEWGYVBVLJEorav0QpXcxDsXVcPoZfVCg+ggq1r1OrEkPTWpdCDEjiTN7C6u
	 gxX+1AHopvn5PnL5qU197T/A9b6/CUWJw2Y3fxnio0VwSEtBHtP3r9Kq4d44XHn8CjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511191;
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
	bh=Cto8aKDf/bnE0QnB3+DWu4SIrEnuUU5bu1Y8Tu5aC7k=;
	b=i2xHoF0J4OSSDapE0QLSNsv3IjmUIZ7y2q0eDhIwxsPoi+fReVSCf6ywzvHVt7gJMdWa
	 NHpzKBG0ZOoqwzyZL/9LoRYe68p7WSOP6gChPMxB0lp732AVumH98kLkDEuxRttFGHUdq
	 4EvOCcP5+gGj7ZqYQtjs4v8xCXe5gOGNTdT1aigTfH+krNW9eDvc09omMJKcVvDZIv5nX
	 4Qrvls0Y5UwC0DvohaJv1biJukaFhweX9f5twzEH9SJa55hqX6Ok1avypCZhUobKw2xg9
	 OtWrhNyOCNyI6PTuXI/TA5H3tL9ZT+2JToDpFsZwNLptP7WQDrgpwxOuiAJt07s1ghw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDgkRZGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CE8606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 12:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDgkRZGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797511191; x=1829047191;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Cto8aKDf/bnE0QnB3+DWu4SIrEnuUU5bu1Y8Tu5aC7k=;
  b=ZDgkRZGMJJVbdHbZD8j2WLRURop2XMjtriHRDU9DQWLdrFPoEnq/E6CX
   Vm3eJ5uFudfJj6NaE9i0oDAlUNUQ85J8FjTRG5vqrFSi/kZ+85OHWk5Fv
   +dhy+tZPSvSTzNELoZgi+la78zBRqg3KfJPifOfuWfcKodNv+gvqQwKTl
   K3zkWmwp1zo2uCqAy6SXp3dfxb54H47v+TtQPuUap/jdDmkvDCWKEdKyo
   2C3zK5NQOXOwJOW2CkEdK/sy038J0sKwHmS/GyU7zOZ7hWPtMcQPAvQ5Y
   w2yX+C0XyUsb5x5zLOvdUms9DexzLaaoE7ezNCiEHXO0h6awyfh6XUmao
   w==;
X-CSE-ConnectionGUID: 3BWH6FJqTxSg9O1sN4NQuA==
X-CSE-MsgGUID: K+t4ZyHlSfSmz/nepInYbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6625475"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6625475"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:39:50 -0800
X-CSE-ConnectionGUID: zaCZ3XMrSOmVucM6b8tvvA==
X-CSE-MsgGUID: R3GF9hsISUCgX/skeM1hNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17642875"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:39:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:39:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:39:48 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.57) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:39:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fa4VmutuHY9xVZWKiytsQ9DYBPo0SIm0gw4GswtTLzbGhhxyk3Wy0dfSMUxxwdVtPKEMdZ+ayyu8GPi5Ik85KYupNOsgBHazv/baxYDkLmiV5BLCd3xpmaCilLDvhZBMJBcsA561IjLv7FOs0qQfW8OeSw75GmZGHEa6ZfncxHsoohluC4Miq/KdnI2rz8/CUPjxRGaL6m2L3Wxq28YYbU/DwEhxRLXPlSTtmuaFQzIUFMVXdwQLeoxekwYEi3vSisd4KWt30J1N3HLM2rGL0tmkkUTwyrFvOw1jzq3yO3Ca53gcW8WBXaS1zUuuURMpffHmbC8cGtUtAxciItJe7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cto8aKDf/bnE0QnB3+DWu4SIrEnuUU5bu1Y8Tu5aC7k=;
 b=cjjy3zIeC9lSPKErml0RWlzK/x7PUo9VIs2aYxEWzUNlhTlKlyJ2hxaRrTewWSc+OiUIPUnLWnGgDUp4euY+dqfiRDUZRpYGUPI73bTn4gJhNoIzjqPH+qMT2zkeqXM9SD1B8Bvss41Jns8fbc2SCyKxFOR/TA5WrVV81GYR7VOCe6WWfzw/CRNfju8AXCdsLleij6L6PXNI6BLdB3CKyCBDgxtvzmgoeZhwIXdJ/SCjFnqXpc1+Ug5tSMSYlj1u9s6Odb5Zla5fN7FXysDexcvQgMnv21a7EbLy08SUs+PbqEnwYXg9erUoUgSN4ohAwIywyGtxLoSEDIeasQHXIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SJ5PPF183C9380E.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::815) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:39:44 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 12:39:44 +0000
Message-ID: <733b3411-83db-4ac9-869f-c301115b2961@intel.com>
Date: Thu, 17 Dec 2026 14:39:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 00/14] perf/x86/intel/pt: Fix tracing across kexec,
 kdump and suspend
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <sashiko-outbox-273642@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273642@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P189CA0019.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::19) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SJ5PPF183C9380E:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b74fa6-93b0-4195-88e2-08df5c3ad40a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 2uPixH2MJmuKmGnnEDjh7CXe9MXaM9mCXMWsK4ihbRvP6ekjiNl+vJ7plw+NRHKPMY9GFSwLwvn5O+x5pOi8QACOWKYSuml2oNnIdOW+6H1z6rVetDiQkihUXa/HvkQq807aCSRXIO3FcahIRSjXLaZbUN86H6sfyLbF8cB+XOXe6d36ODEbDH6vh87/vDw8m3MsEyv5mFt4SUZmXEmoQ2ZgmhS2G6yuCTX4jXcewlh1oR1zSYBS6XgZ4K3kr0kEgx8mcsjOPUMyEfPCsV+sVKjBno5dwU23FpsigWAPsi8EI3fvQpp6vB13IBF3gnUDTcw+PUO8NcacCayYyI07/PBxgndm9Y/Lpr5WJDv4fXlG2oyGXTEOlx7OcihYTMFjLQWnCpF9sjHJnObnFUDJDHkVHOYrCschaQQAIHRploZwkcNDuX0yEW5Wl+8I4F9UZkKTmaJ3ZuiW8q6yXJPbIgWlBnCb5R6RvqKwuSqLxRuy9Dml4fklTDI6cPiLgZaP+8FSG7suqev/5VBTF38zXp9eW7jCO6wYmrXUpDnRLvw+//psIUX3h9gDksN8K1bg8MzjvHpHeiiZmOGDvWVO9d4sKnjaibvyavLxJVlztWk7m5gLFufCmCNRjS3QKXlJ0RcdFTmBdWoibA7RmpMjsXFHR9Lt1DMwIDMkt8kq7RI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RkVuY01aVXBmMDN5ejJralZ2ZHI1QkxEVi9RR1BoNllZUWlHWnJhTERJUS82?=
 =?utf-8?B?WUJEZnB2MFZrVGM4SlFPczlPbWlickg3NW1sVnZYTzkzbXVXZm90T0Y0N0ZC?=
 =?utf-8?B?c3JGN3JyTUZ0dnVEbkJzS2NsaEVVWWlrOEkxbUc1MzhlbjgzYk5Ea2VRWlg1?=
 =?utf-8?B?SFYwZHdZQy9YQTlncHlZeGVIa0tnTjBHMUR5UXhPOTFEYWdySWU4ZWxzcGdF?=
 =?utf-8?B?S29TYjNtdDUzbWxiVVhtNStVdWhnUDk5dnl6ZnRRU1d0MzVHSmNlVXBMREdE?=
 =?utf-8?B?dkJQdzIyT0NQSzJDTmltMEhESGhqNXdickxaZzJSWjdhWm0rMkxxUlptMG9w?=
 =?utf-8?B?MWFXZHVqdjlrS3dzWEVVdWNqSm04YVNXRFY3Q1BWbjJVTjBPeGRCRENBdXQ4?=
 =?utf-8?B?WXBVMjBQdVNaWktTdktsY2ovbHVjQzhnN1MzbzBNcjZOdXQ1YWE0azBQeFU2?=
 =?utf-8?B?ZzVjMHl1Vy9IYzBFbndSdHZMWXlJcEN5QlZBbjNsdUFUUTFVdDZ5OUJKVy8z?=
 =?utf-8?B?bi9qNlhvM2I3MzRQeCt5QkR5MWRlNTFsZGJFa1BDLzgxSFZQOTlvZHdyWDVC?=
 =?utf-8?B?T3lEU3BqLzJ4UExzSW1IeTJqR0ZWSW1uMnVwbmFDYjByN3hodm9yZG9aK2ZV?=
 =?utf-8?B?enF4QXRsdzlYUVFTd3J4WVVpd2lmM1FmU1oxalB3MjgxSXh6dzRVQTY3WWVq?=
 =?utf-8?B?ZDNDQXpWYUp1QVU3b25JVWN1NURweE84akZHWVdMSktoTkkxY2JUb3p5Yy9E?=
 =?utf-8?B?UWUwU2FnQ2tNdW51RHgzWjB5dnovQWNVczFkN1F6cTQ4bnNXbW93ZHhZVUhW?=
 =?utf-8?B?aGI4QXNSQVBxM0kzQ3lETEVJRVlrTElNZGFPc2gyOG12U0h0d3FFNzU4YkQw?=
 =?utf-8?B?cVdRaUxJdXAzUlhLYjFrdjBkamZYV05JQ0xRMzJVR2xVc3VpcHZaSTg2My95?=
 =?utf-8?B?RS9jRlJSV21peDAvTXBlSFZ1dU54YWs4UWRlUjdjT2dXTkh6R1ZhOGNoR1VZ?=
 =?utf-8?B?aGdUMFlhZVgxRUcyT0MvcFZkUm53S0M4TFNSNndTZjhDNkJCRDlMbkxnaVRU?=
 =?utf-8?B?UGhBZXZsYzE1WE1kUVA5UFJWVzdZTGRicWhrOTBaa2dLSjJ4ZHpFTzh6djEx?=
 =?utf-8?B?dnpITHdTbEFkRWNjeG5JQ1A0aDB0akdFUGoxY056ZzlyTWFoWmRFUkI1MVRH?=
 =?utf-8?B?Um9iTERpMFJMUnNzT3g0cDJlcllENzVqSUFNV1FVQW9rV2lETTdMQm1MMWx3?=
 =?utf-8?B?R1l4Q0NKUERVcytYSDRPVEVYVDZNMlZ6VThBNlJuM2VGRGp2cTJKVVhSSkZs?=
 =?utf-8?B?SHU3RjRmZ2pUL0pEZ29kYzh0ZFJ0aTJHZWo5ekVMVXNrMjBLZXBZbHlBMnVS?=
 =?utf-8?B?ZVMrY1l1UXRTR09QQzZ2bURITGVydFBQbnlaRFRHZHRSMjZOd2hCQmRQRHEr?=
 =?utf-8?B?Ukt5VXZzS2Q4YjV4VHVVM3lYWmZNOUY4anExRlpRU2drTlJUQktNN0RmZjFZ?=
 =?utf-8?B?RDd3YUF3L1F6cHMyaFNNMUwxakxPb1VTOW45U0pUTkxqNXpXVDZVdytMVStm?=
 =?utf-8?B?dDF4VUdqSk1XMHhtMldPOFhFUGxNdmMxSW5vS2tGdjVXbnNQVlRYbEord3Qv?=
 =?utf-8?B?ZXkrVGxjUDF0OFFubDVrcUV1VXpTaXorbFozZ3JBbEwyYUZQSlVLSW5KRVAv?=
 =?utf-8?B?UW8wdWdkSjlxZzdIUE1aNmZtSlpNVlZHVDBNOVMrRTNOSjR2U3MxRDhrdmc4?=
 =?utf-8?B?SldtVDlKTjV0SWdNMWdiMnJVN0llRzhJUlRVOFQxRFpBdWZma0I2cTZaOW9K?=
 =?utf-8?B?RmNsalBGTjZ5djRhSytWektzUEVZOUxUUmxFYjlUQkd0aGJlVUcwSW5KYzc0?=
 =?utf-8?B?M2FodkJYRmVxK3AwLzliV1BwU2RHOVRVSUxXdkIxb0FENFlqdWNyTjc1K25V?=
 =?utf-8?B?QnV4c0ZScTRtMFlRNXo4K2JGNExGc3lOcE1iQ0lDb1NBOVV6MmJOMHR5MmVG?=
 =?utf-8?B?TFkwR0RTTGxuQnhVQTRGVnowbXVMNjFybTFvbnpZazl6TW5zWjZ4MWkrd2hN?=
 =?utf-8?B?NURxVE90cXltVElFNnlGaVkrSG03NVhubVRkS3VJOHk2WWx4T0NKS0NuLzlw?=
 =?utf-8?B?dkYxa05VVGwyUjd3cC9PemJYandXY2xiZEsyYlFNMm84Z1B6SUxObTZGRTIx?=
 =?utf-8?B?L3pBWmdxSTdBc2xZV1FwdDVlL09yWll4UjNrNERabGVmZm9BL3pmeWFTZkpM?=
 =?utf-8?B?MDIwemd3VU5zc2ZyMTBWRmU4ajJvZEFDTWxNUlhONHowMFN4NTZuMnpNZDVB?=
 =?utf-8?B?aDJGLzdHMzdmaTg2M0RDcGY1R2l6Z0pzUHV4Wm45d05tSGp5S2hvaWJpUm1H?=
 =?utf-8?Q?Cgy96A46ukzJKzLg=3D?=
X-Exchange-RoutingPolicyChecked: hp7hads7F0nPPgPw30xPLd2p8pIWzDdSuiK3aWx3uLGxZUJyhNA2V0T1tKfC5Tifh3I1St8Ic2VCReRLb9Z0E1KGzLLOs88jvQxCKRidhzAehUwLab5Ji2lvM+u/bnGbqNo2O81q3vWWeYRdyGXU7o25BmOoqhSDB5VeOTRJ6IM5900ljWWf2tyKz/DIXAA5IkVZePTgWe9tq2SnkRDpcPz9yoWL5qa91a7RApfLmx8LNYsJsJwmB/cJJu+xaD1ofVAQ2p0C6jzL1fY86GJkCbNe9c8jlCyv+nc5TS3StVEpM7wIXH8fg53BQEv5qnhl2xMxIs4H4iI72T2B6y5/SQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b74fa6-93b0-4195-88e2-08df5c3ad40a
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:39:44.7294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8iuKpIEj/JjrXv9chVR41eEzG7CuAb/A3ssGZf41eUxLttlgN0YZNl0ARfYQqHpPvYgs3GSK5p6KnVRieFcDjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF183C9380E
X-OriginatorOrg: intel.com

On 16/12/2026 20:12, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 14-patch series:

[...]

> Detailed reviews have been sent as separate replies to patches 1, 2,
> 4-6, 9, 13, and 14.

I have replied to each of the 14 points.  None of them needs a new
version of the series.

AI Overview:

Outcome per patch:

 - Patch 1: both points (ipi-mux, LoongArch paravirt IPIs) are not
   caused by the patch, and need fixing in that code.
 - Patch 2: keep the RDMSR.  Broadwell only, and easier to see that
   it is correct.
 - Patch 4: extremely unlikely, affects trace data only.
 - Patch 5: no extra Fixes tag.  The other three points are
   extremely unlikely, affects trace data only.
 - Patch 6: both points are extremely unlikely, affects trace data only.
 - Patch 9: extremely unlikely, affects trace data only, corrects itself.
 - Patch 13: the NMI window is harmless.  The Xen case cannot be
   reproduced, because Xen does not offer Intel PT to guests.
 - Patch 14: cannot happen on real hardware.

Small fixes to consider picking up if there is another version:

 - Patch 5: write ctl | RTIT_CTL_TRACEEN in intel_pt_handle_vmx(0).
 - Patch 6: return early from pt_event_start() if the event is
   already running.
 - Patch 9: clear snapshot_allowed with handle_nmi, and set it at
   the end of pt_config_enable().
 - Patch 13: clear handle_nmi before reading hw.state in
   pt_syscore_suspend().
 - Patch 14: smp_mb() after setting perf_shutting_down.

