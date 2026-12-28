Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798482002;
	b=puXk09aA1nlCSPnYjV1G/y63op5HS+V0a3xmUrvDemqceGhxsVNS+IqN9kJ3B5zv8KQN
	 2VyOJWfK3omjPATp4oRhHcZ+F6s8kFgy/DnR4APxAAO/UbvVLazrb4t8DM0mHA0r+ptMd
	 wuAjfr1CUgNcko2H4eY/luCVvuKnpvEDkiR99mfwz27z8JT7CaL8linORriibHTJe0yis
	 Nbw6Rl/+Mqo9P1NolMj6AyYegKPKK/YsUwoZ733+hVUuFf2FFmNXWDTGJWg4bGHKg+w5H
	 LUUrUTJ5WLO+KB5sQaaq4QwVQWx6UNcSQ57347F5Zt6kVrp6hL4qg7r7+qHQ5+mCe6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482002;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ExV4U5ncQeRiklwvthOL1o2i6IJMGBcrZHZHW6gekH8=;
	b=ZOr5yuUEOtZAs2QlORLS2mpeC84szym8bM1TJTSv/Ul2Vpifb1XWIWjOithNKWt1bb65
	 2ZRGNQrWvYdt0b3ofsbVQ/uHeO9qBpkGoe5P2uZkPF57Ik9HgJzQN8Yt0zP5HjXCUm+4U
	 MaK3mWBvXeHvwrlubAtLzCoqlkuYbD5u6FW+7lJ2vvglIBuvDJXqwxcOvkd4VIdax64rJ
	 ryVLlbbN9MC6SpFbhqhQ7L2Lq0DfQJLue7xOHUbx/sSWwBtcefhzfPTUfF8F+lPHTI6no
	 xfp1hH9PYGRYfuZULuWDt1sPia1tJh2TUxQYmPUIW96CRGGwQi1YL9xPoT8BgeIOWjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nEwH+sZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB62606A31F;
	Mon, 28 Dec 2026 18:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nEwH+sZL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xQVcWcxlPFH3elYWs/aEuKZ+NAeydNTTGB4CiA1E0sPzF7IRs8CNvgxG55kC2msvpHlQm0WuJS7qmedimWMSGn184bQbyb4vZNwUTSUz7TRP/NPlDbTG0hSafGUrVupuSeVsoNkJdda8YWgQ77J05Q9AY+gCF0PSUIGfZWx39ZHrODT8z6JrSY5lvhwZbfKTvWA9DfVw7XHEpSkxd7igHsPv0Nb+/UJgfDm/4W7PV5lz3PyYlyQqgghysC9ppvai1UW9ob1g5il5joxz7LRB0Q4BBG63W3CDZ66M/eawufkqz8LdD8VUIXUWE3WloDWB3c+rmWKCTYJInxqmf77PBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ExV4U5ncQeRiklwvthOL1o2i6IJMGBcrZHZHW6gekH8=;
 b=e9ohKEvN7DLTWKPh7v0IC+jF7eudI0VNdI2BR0V8LmZr6GxlVGzBR9qiJfVOKJUgUUMypnVDTLB1+1smL+GIYvlmbx2hk+KQz98DKcwJ2VtYZxzCCZ+4nWSdHm4B7EnxplU+2rwgIOKug6vneb0QKhQjvk5yEEW+2CUDhznlo3hARQUKdWE8pA1O2ZXyFFbHv8D0L4YUJoaD+fvOLAPxAlJSw+epKPxmgeeOwhTHK3k57lpI8pgC5IR7yuI6BLf2wFettlR9iBzW4kenY22bqOYaqVHyRKUEtZSS0aPpqw86EKfahio20RAVgw0ZYeMWKkej4oyrZdaCl9p5TNOEQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ExV4U5ncQeRiklwvthOL1o2i6IJMGBcrZHZHW6gekH8=;
 b=nEwH+sZLOA7I06edh3yMq84kieOihHq7z6j3j8X0vE11iEGnQ6kI99n60Q5qPA9xmwvPFFkTSqmZKCriNzXbgsGfD1WjZnXAuxwe6Dm4BDccpkjNVyTL5OA7IQtcdfmhQn60v+UDo/0xqvUMd8IQ25sF5Av7pcIhc8CAYKfKVnE=
Received: from BLAPR03CA0180.namprd03.prod.outlook.com (2603:10b6:208:32f::10)
 by CYYPR12MB8730.namprd12.prod.outlook.com (2603:10b6:930:c1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 18:19:57 +0000
Received: from IA0PEPF0000003F.namprd04.prod.outlook.com
 (2603:10b6:208:32f:cafe::38) by BLAPR03CA0180.outlook.office365.com
 (2603:10b6:208:32f::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 18:19:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF0000003F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 18:19:56 +0000
Received: from BLRJANAIR.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 12:19:49 -0600
From: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
To: <linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
	<namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>, James Clark
	<james.clark@linaro.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>, "Borislav
 Petkov" <bp@alien8.de>, Ravi Bangoria <ravi.bangoria@amd.com>, Ananth Narayan
	<ananth.narayan@amd.com>, Thomas Gleixner <tglx@kernel.org>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Sandipan Das
	<sandipan.das@amd.com>, Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
Subject: [PATCH RESEND] perf/x86/rapl: Fix use-after-free on rapl_pmus_core on AMD/Hygon
Date: Mon, 28 Dec 2026 23:49:34 +0530
Message-ID: <b672c7944b491eb70dce13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003F:EE_|CYYPR12MB8730:EE_
X-MS-Office365-Filtering-Correlation-Id: 9243b812-9f56-4902-3758-08df650f2d15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|82310400026|261223233116899003|1800799024|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	pwEmnDaTnj/GzBfiR3mi9KQliXCdeK2F+MO8WcIK0TyDP/q7gikUtkjH1dN7ueV0HRzWTl6s2M0y2FgTcktnJ6h3JOjgmMKkuXdnqToYsWjUjBC5P+FYrIkSyBayHyKWo2lK4Uh2Lm59yGQVjp/9QNC938M5OEIajnOj60QxQKnPaRZYCi3lt2SEGuJAwQiLQKCFRUsS+ZnS4hSlwWxchLWlih6VOQY6FvedfvHdBnG+hWrsxjhUINKewe6b4NBd7uNGZvd3PqFYo5ZZ8mJhfCDJQJ+v8c9NOB6ZCukS4+DjDTW/Pfqx+1elUeIPJd3T+v41T1h008zHN6YLC0MP5BwfERPBjtvemDtkTR2+/gUoPLE2Z5SGZ7G1CSxe10CAOAaV9z1aMzrcxLi5PedqcxrMr2qsB1uCgwr1XIFGU9CbSQV8NcAQFf791FFeznXsiiDamrGRzcoKcXNpP+dp+l6yRDkh2Ny3vJGHK3dadDPBnToutA0fTn96u+CuZrDeQiN2O3vg3LoMickuw2Y6y0GJU7CAIPX5/pa9vBK/z4Y/ShoIvVnqfQqwLYC63PIT2tj538rveaQb5OXz5iD/4g1X/YhivGnsC0QZ0WOCtNsHGQ+ddocXmEZoh0Q2b2nEou3kgJXD007HBI7vO6A7vvr1HOeqbYllrqMh4Msk/YDZ7ZLQk3zm1F7oNhD15V80u53zfPE/rAMBbMrGKD1Okg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(82310400026)(261223233116899003)(1800799024)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LSrKj7NxwchviFAb0MZLHug0bYhfn9myBqR261OE1TaXCGqA8rqdF51mFKF8iFbmTgGHP3RhJ526+ZWKz2sE7q+iGiUQEAq2EMDhF0a5pUYz4tJ41zNkdZf4F9mJJBqZ5P2EJZm+r3WzszF++9Q5G3JB/ISczhcB9Gu0vT7zXswLDT24ogNWQoGs+vG1dCZvI1YKTqpm2dEmuwJIBevgkvlAmwmQDnwrDbcP3UWyXCL+tFEL9AOon14BfQbk8tWQoFxCnZpjh7drWgyt0D7XuqVDeAXi6iXsQpu9vq15eNBjj60QF37ICcUAoemSTqhH2hFZbtrCgi6tjBj1Fc7Bu2r/tHoZjuDnLg8GyWZVnDbise53w/oQWMAVsXH+nl0bQvKUhTeqEBFEbDv/5Ae6fF1Lt4BNqO1ShIYuhjU5nnJkYK0WqL1xnqK2df7VCxGS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 18:19:56.4731
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9243b812-9f56-4902-3758-08df650f2d15
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8730

The global rapl_pmus_core pointer can be used after it has been freed in
two ways:

1) init_rapl_pmus() stores the newly allocated rapl_pmus in
   *rapl_pmus_ptr before calling init_rapl_pmu(). If init_rapl_pmu()
   fails, rapl_pmus is freed but *rapl_pmus_ptr is not cleared, leaving
   rapl_pmus_core pointing to freed memory. rapl_pmu_init() then jumps
   to core_init_failed, where rapl_advertise() dereferences it.

2) If perf_pmu_register() fails for the power_core PMU,
   cleanup_rapl_pmus() frees rapl_pmus_core, but the pointer is not
   cleared. rapl_advertise() then dereferences the stale pointer in the
   same way as in 1).

In both cases, rmmod can result in use-after-free and a double free.

Fix this by setting rapl_pmus_core to NULL on both failure paths.

Fixes: b4943b8bfc41 ("perf/x86/rapl: Add core energy counter support for AMD CPUs")
Signed-off-by: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
---
 arch/x86/events/rapl.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/rapl.c b/arch/x86/events/rapl.c
index 8ed03c32f560..b67986c58146 100644
--- a/arch/x86/events/rapl.c
+++ b/arch/x86/events/rapl.c
@@ -763,8 +763,10 @@ static int __init init_rapl_pmus(struct rapl_pmus **rapl_pmus_ptr, int rapl_pmu_
 	rapl_pmus->pmu.capabilities	= PERF_PMU_CAP_NO_EXCLUDE;
 
 	ret = init_rapl_pmu(rapl_pmus);
-	if (ret)
+	if (ret) {
+		*rapl_pmus_ptr = NULL;
 		kfree(rapl_pmus);
+	}
 
 	return ret;
 }
@@ -939,6 +941,7 @@ static int __init rapl_pmu_init(void)
 		if (ret) {
 			pr_warn("power-core PMU registration failed (%d)\n", ret);
 			cleanup_rapl_pmus(rapl_pmus_core);
+			rapl_pmus_core = NULL;
 		}
 	}
 
-- 
2.53.0

