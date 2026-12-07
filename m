Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658438;
	b=JBoUkp++D+ozEvfm7nNYFFJnN4ejWp9zBaRmbti6ZL7butwn9eMx/HnxgljMrs9zEBYX
	 07fnWfU2xYfUyIH1BUUypnSYjX0leTGJgaJ3eahZpx+Mt3h8bMUo+lv8CxSO437bT1zYM
	 f6W4FAEQtYcxBuTJ6a9ur7t56ey0fwjByI5C3qd5jPFZX/DYrmadn8zpPYBvwJXilnJFT
	 5QWysUQfCWx9b2krdlILr1J3wCClAwCh4cf2H24bqGbu3OinUJ5jySe92KSFTjUFO9kv+
	 0GOnR4MO1QqlEdiMmjClV9FoPjteRmOVVlHPUHOpd5IUphAHeADpeW69a1Vhn3at0kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658438;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=r64hyTmPWcZXeUcNZw5gWl1huQ591WfKpQR9lCr8rQY=;
	b=5VpP0MCiJg6POXKk4IgnqXfJ2FbgkqDIBoFXtdAKbqkEQPFeC2LSap0SUOwbvvXR09RQ
	 q/Sz4BpTwf0yijKd9jmSQSn7WWRvmSj35kRYK7fBQN8XQg14KOTKZhEpSahwD0ZGUF3hx
	 Hv7CrmvtS18CHKU9upk9WkHk0jBjp5KyCHblttzS+OSlcNiV29o7pcp4BC293oSLKRK3n
	 ARZgIJqc0l2XRQIZga585oUsfLqtxDZCh+HJYNjex1fnmGNKMTZcexfSzbMYjVOFtpctG
	 7gs41qHVmyHb0QyRwCwGdEbB39dQvJwvJBPLsGd2+/ENzGhxfte3cwdffLT94/w6DEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iIKPTx7T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011059.outbound.protection.outlook.com [40.93.194.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBF5606A326;
	Mon,  7 Dec 2026 15:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBF5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iIKPTx7T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HXtsgrVY/pCShgry4kY5EqpVINV8URn5fFnHFvtSnCa2nh6JAXxgquQaA2uncKgKqQTOX8yGdxjYg9A2pJsoZ1zVK/3qE7ACWEJ0uIO7+7WVTJ6dqRQeIpsz5rLqcnO8B6UT43tD7OHnymx8pMDCyh7BpHF8xxhpK6nvGJZ+LAYexBD0ceD+MUkQe3QQdThfpY7tGBXcRRcnb0Itwjw/Vm9ex1Pg7I1R6bF+ac+b2kz+PWontHJkGI4Z69Fe+MtKsJ/VXx/QEbZTu/X8f/6AmnRlo+RUkBzTDXwBdmrgev3Zny8tkMXFexAWVW6+7mqsB1yXvKSyzBS5Q+npEH4Kyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r64hyTmPWcZXeUcNZw5gWl1huQ591WfKpQR9lCr8rQY=;
 b=GUPBiJRGVHLhCjR9lsS5ixa0v5eCoIeizkYY/Ssvh/M4nndRaCW1IPAzwL7VJ+SHKT91gNlIiN/nLb63ZHokSaNf1J+Seaor1O/Pp55Mh+RiPvNzTICCLIkfGXyyyVzPu/GF0SEaGF4rQekDUYiskhrd26VlA5en8twy9Y7HRjjoOVcBdo3OTUNV4AoYk1cT9nMQTxS9XbY6fqQvLzCiajSAbvnLXPWWNSPJxnqv+fgxsCx1lDt8WL6E7gqowYEJ8XMDP8ZQkPyyKvPHyIRkmuhWnueru45XHxRYRwNqHD6vnv/C3/IPQgMBVfbK5hHb2+R1KyHwElmoPuQ6xLVXrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r64hyTmPWcZXeUcNZw5gWl1huQ591WfKpQR9lCr8rQY=;
 b=iIKPTx7Tx6OT8Nm/xGWeabcoifSEkzH6sll4ZmzC1TUGGF/5oW49bpmaS45SuON5q1kHedOHUYFKrFxswdtfv1fCWKcywJ7ACwBUrQu64Qm4OSJwHLucPCqOO+ZHKrkzG4gSqBa0aCLg/RpdlR284xopChU7JGPUOWgeEiS1RrqaKjk0VCHZ5AegLZARohJX6TmYlE4dXqv0mdYxeo2sEL8JJu3LXDuEGD6xKs5mnfQkmdVkDeI8C78v/QIeQjqzNTd2nXF/qy8B4IhommxGRc/Dd23hoY1rdqAwqOlW/rFhCBo39QATa77GOhQsIpBsBOc1sP0v6QTcO4zH5Fkilw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5126.namprd12.prod.outlook.com (2603:10b6:208:312::8)
 by LV8PR12MB9184.namprd12.prod.outlook.com (2603:10b6:408:18f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:47:09 +0000
Received: from BL1PR12MB5126.namprd12.prod.outlook.com
 ([fe80::c3e7:1bc5:2b91:1cfe]) by BL1PR12MB5126.namprd12.prod.outlook.com
 ([fe80::c3e7:1bc5:2b91:1cfe%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:47:09 +0000
From: Jan Bernloehr <jbernloehr@nvidia.com>
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@linux.dev>,
	Will Deacon <will@kernel.org>,
	Mike Leach <mike.leach@arm.com>,
	John Garry <john.garry@linux.dev>,
	Namhyung Kim <namhyung@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Matt Ochs <mochs@nvidia.com>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf arm-spe: Honor --time ranges when synthesizing samples
Date: Mon,  7 Dec 2026 16:47:06 +0100
Message-ID: <20261207154706.15694-1-jbernloehr@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <640ec2fc-12a8-4ea2-9332-4c8285204db1@linaro.org>
References: <640ec2fc-12a8-4ea2-9332-4c8285204db1@linaro.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0041.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::11) To BL1PR12MB5126.namprd12.prod.outlook.com
 (2603:10b6:208:312::8)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5126:EE_|LV8PR12MB9184:EE_
X-MS-Office365-Filtering-Correlation-Id: d6693d3c-23d2-4fd0-bfeb-08df54795a18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|21046099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	HqT6V/fu3kwTPBTEIygLXJjLC+rWHM4zSlYgq0m2Z3M/UYjY8Wy+AVZdzJ8o+IQJq6ASqez7pjg2+MQbxou0cLDsBASZ9awnm0aKIbWSd8wjbc7Zk4Z9vj5siGJfdgUf1BeUnVJWUWXxTlT23jHdYdCs2Eh/kzMYPdUcAzfku5S+4SxZn+etXifz1Y8/urIV+wVVEAsaMaH1zbP8FcY9fL0K76yQyEuqKgK6RqrX3JbJ+kBQHZ/8k0/xIII7/opBdqoxbb3Pu7TGy4cI9n60jUzek4skO/O1/puLTOWvJalgM2ZsPdQ8Qhx3wB7z6NKEbVNdaSnJTDSAI4p24X893G/fzkF3m7D7or10zCBz+F6zH7xswWfhrJDb5mfgr1Qdb7pDuPBvXeSigmoobrcUZLUAGclE9B1DRy6mWZ0Sdf94Ya9sOigbOssuENVttkbncmQT7VaOawbHpruzR5jCqx0xA16tWeZ/yoc8h0tgRmAaxylyAiieV0KCPDnSFD9rtNM0lmZyK8ahrZxZXHKxEC2Ry7yM/cgjH66DMnUXiCn3q/wiguTPS+ZV5vecyDDUGbgedqJFQ964A9Nm39aUElqPo9LgRFe5m9/u+gPACM6t7NHUmAXMwId6xOuZLp6TDpnCY8gaX56XbbMFyyF+Pd8iQ/6M6oa+mxFeCPeccV4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5126.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(21046099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tORigxIVVPXc9fiwAZrFTQ2asTyGgz6/qPZAchLTWvpSYpp33/KJL+G+hA2T?=
 =?us-ascii?Q?QmHm9qVcdRsaPd7lb1ASXjKX3akjng8BEA4r67sO4LRTGVgTJepo169Sn6A0?=
 =?us-ascii?Q?6kVGxMHDuu0Az8tInWRy2ZnnRArDaOusvlIMv9uRO/XWinmUGprC0N4Oml6H?=
 =?us-ascii?Q?eouQXCJwn0+y8hbvuv/1J3IzOlwV4+EM/S9QhPLZK43UoeOYFftt26kfB12k?=
 =?us-ascii?Q?VhP/ip5A1Xr7Gp4NZ4lGFhCSHwD006TkPpMRrgOvO5Sah3jsoAPcSWi1K0jw?=
 =?us-ascii?Q?nv3/gSou6hNPuRS+5UKS3Y+l9tirddCJs1Rf7FM343C87sh0nUmCPhT9kqVl?=
 =?us-ascii?Q?/7BiRVo01+u7gsLWuZQcD25bJi+cD+cAJoGnEsWOozJFXn4B4g3xaltODJO1?=
 =?us-ascii?Q?TqrdH4xsdICoDQSdIEHF03qu0x5SlIaxifobgBIu8vloUzOjabv46anftrcp?=
 =?us-ascii?Q?AlbAzdGrQxwxkLE/z9z5T9LsqlkkOH//IPrmlYOwlDjGtpfN4o257kKMJby5?=
 =?us-ascii?Q?fObPH5ghWUNBFrIc0XRyM7jLcv1IlOsXfH0u79A+EIuW70h8oAjpv1Srt+r+?=
 =?us-ascii?Q?PA0JJMNPScPghdKDxMkNZYmnRXdBqT1FOJpXhRAiDaXrG97plnwqnDEmdnz0?=
 =?us-ascii?Q?Mw/eTJgb9e1MIm+Kltav8U1lW5Z3JAA15sieYzWeTupe0lKbmlG1tCT0ut+h?=
 =?us-ascii?Q?VSXTKPzZsSAlv3sGwAUgJeq+316DG3UbyNCMS03Lb9HoMzB3VhwF9InraECq?=
 =?us-ascii?Q?V2fabC7NdVajwCZHwVtSyFFabepbDndfGbyhqpHr5NaC3dKbwmlYCObs0nJN?=
 =?us-ascii?Q?KH/7YHjsMgbjLUg+czWDxtIIHj/gct7wzwsz9VBItYG5EdjLHQK67drylE1R?=
 =?us-ascii?Q?Azo39KtsOiCd4RYLBTRuZOPTctsurxcMjOLKxwJ8FaGBRh9ZNdFTpjQUBmKj?=
 =?us-ascii?Q?Gy3M2lFUhoAEf6+rCiYe6CWW2dueFvKUdZJmZQh2NAC0ONy81HpJL0Z8Dc3Q?=
 =?us-ascii?Q?TsIoYq3583qmvo/02bjuAUyCdkoJ3K1cblhW+fKAp03uQscyZr7eQKTs8DtE?=
 =?us-ascii?Q?nAa1TFuAwQfP/f3KdqvByD3Qc1YjWO6eltm/dVG0kqffLLs8f9NUmOQORikp?=
 =?us-ascii?Q?4JBwhadK6mE/jYDn5yZZWMjOSBbB3s0z0/CQPNtfuPnXR1mGdZ5+8hEaLD4N?=
 =?us-ascii?Q?BImm1Up51Jde2GmGCPZkz5JNe6TKsMCebTS46GDJjMnf6cCAGitdDeYjFvhn?=
 =?us-ascii?Q?KYTC5JbBWVF8uJA3Qwmny/fkqgucjJiWjpkDJve7fhXOA5YepgbOee7YbQbi?=
 =?us-ascii?Q?6Wei7tMz3NQRf7DcL2nEohZIrO9fCqPfkqApzXkayagv80cYbb0cQ8VVBH8D?=
 =?us-ascii?Q?7ya4A4ufnvsqmsiErzsg39Rt/X1HaHc6Svd/ZedPse8OYWIXa3JQpaw7qkUd?=
 =?us-ascii?Q?Q84PZX8skC7HjU/lHM2SVNOgtGu2RV6E5A7yKAGVBm+dXNbH9F/2sJmxl+2c?=
 =?us-ascii?Q?X9kXZKAP5dbDDX14MlBSoPiKNPbF4sjQI99r5gxwWUocNIn2XFO5sXS+KVMM?=
 =?us-ascii?Q?KWw/RuxNJYnaGXR46EQB9R99/tRLC1Ibgr+CmZ0McZ8pW/fJX4JV58zBRPPb?=
 =?us-ascii?Q?QFnJQ74wzPlyCavJzIVLfH77qPbJx3R6izgXvCmMHkalZw+SDJGdX1ATJw9h?=
 =?us-ascii?Q?tFgV5oaoa8D3POkkpINAwxD/99p3iLMZT0r/+j1Bsh/MCsnbZVAxzQPvaisd?=
 =?us-ascii?Q?wpC8Zqc5XQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6693d3c-23d2-4fd0-bfeb-08df54795a18
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5126.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:47:09.1808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FlSZSSRU0Of8OmkXOYqZvjTJH165Ak+qFEZuvaVSGXmgNcKh27V7pY+I1rGI6078oK6PPVeC4TjZXvix4cgBmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9184

On 01/12/2026 11:56, James Clark wrote:
> A zero timestamp could be V2 erratum 2813408, but "days old" would be
> something new wouldn't it? It says that timestamps could only be "zero
> or off by one tick in some cases".
>
> I think we should dig into what the root cause is before coming up with
> anything. Can you share a perf.data file that has the issue? Maybe one
> file with the 0 timestamp and one with the days old timestamp.

Hi James,

Agreed. The big files from before weren't kept, so I recorded short
sessions on GB200 (Neoverse V2, 36 CPUs per job), each:

  perf record -e arm_spe_0/branch_filter=1,event_filter=0x2,jitter=1,period=1048576/u \
    -m ,4M --sample-cpu -- <1 s busy loop pinned to each CPU>

About one in five per-CPU traces starts with a record whose timestamp
is left over from the last SPE use of that CPU:

- Back to back sessions, about 1 s apart: 34 of 180 per-CPU traces.
  The stale timestamp is either exactly the last timestamp of the
  previous session on that CPU (10 cases) or 0.1-1 ms after it (24).

- First session on a node: 3 of 36 traces on one node carry an
  8.4 day old timestamp, 6 of 36 on another a 10 hour old one. Both
  times fall inside an earlier SPE profiling job on the same node; on
  the second node, at the end of that job's 20 s recording window.

- Zero: in an earlier run on a node up 2.4 days, 6 of 36 traces start
  with TS 0. I found no SPE profiling on that node since boot in our
  job records, but I can't rule out other use. So 0 may just be the
  value after reset.

The records themselves are new: the PID in the context packet belongs
to a process that only exists in the new session, and the PC and raw
bytes match nothing from the previous session. Sometimes two or three
consecutive records carry the same stale value, even across a context
switch; after that the timestamps are fine.

So it looks like a timestamp from the last SPE use, however old,
rather than only "zero or off by one tick".

I'm sending you two small files off-list: the first session with
8.4 day old timestamps (first records on CPUs 7, 20 and 27), and the
back to back session after it. I don't have a file with TS 0 at hand.

Thanks,
Jan
