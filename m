Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022872;
	b=IrSONwQCJD+iTcLaMRGxUItj65xJs0JZsOzyqu7DAgU+WAi3OAtm2mXAfC1DJ2/QkPCk
	 frMYYD1qVCnLRsRAQeTvgr3fOUtF2sLe4pmZqrFWJ9jac9BQKUD5C14SPyzISivPtSvoN
	 jS+hJANQPmcYUMh9oYrfzSi/g6kQ+W4H7NJDtMfRnrC9fx9+ZSq7gvbeYV6LuABfYjhld
	 ayu5dCR0iRP5sPSDKupZYGCYyU8DFZcxmWyG78QNZU1COf+wjqD7u3k5d5o575m1jZkmG
	 +iS0ANmW/beVNSL8ZfypSWj6lfs36EGBfhcHc7CCNJ0yJazn1LSDAHUESgoouOIpykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022872;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=M/Eb+R7S1xliNMNU0SrgYCC6gQSkQEZm4SffkoCQje8=;
	b=18xWCFmfqNe/+8om+8/1dAxLBYbSmlDuEcfAyHa8JuZ7188nmbE/l1RVqWEL/72EQWXS
	 I/IkKkOrpgFgLa3oJLmBW0oHe3SY0gA5y4tUNXLZBoS0/iSV74WiOUFkkKUh1BCfiMnaq
	 MOCqbys0ku6WluxUTv4G3EEdjuhinxDmD+nlVbjQp8K0tMhyFJcg5ZFM6/PGnfqFC52e8
	 xhDYQ+E67q2fqw9odAhbGscDIGJ5tDQshhNWI7jlRxqOslFCD2/wUGtoGwG/NGMuG/l+c
	 LPaSo06d7TCgymHCPyMqvTXCgOlQQRBu9HzLyjNFn52V/iD5equFGBsq3cIAtYpQa7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OwtYEa96;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01803606A31A;
	Wed, 23 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01803606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OwtYEa96
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M/
	Eb+R7S1xliNMNU0SrgYCC6gQSkQEZm4SffkoCQje8=; b=OwtYEa9625N5hDjc2p
	BxE8W7jq2OCCzAkgSgf4x98Mo08d1FJ5BdMTM+Wo5aDiw/RwumeTM7aOKQQo2gxQ
	QNTxAcSDCEXJobGMmBGIoYL1XSR8bpVeF31JBtGWh5gXi+GOoi7EgPxTqnUcCkuG
	ibZWFnd8RT5QZCT0uln0S6GIw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3tz+9pitre8L8QQ--.36722S2;
	Wed, 23 Dec 2026 18:47:26 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] perf/arm_pmuv3: fix branch stack leaks on probe failure
Date: Wed, 23 Dec 2026 18:47:25 +0800
Message-ID: <20261223104725.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3tz+9pitre8L8QQ--.36722S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr15KrWkCw45GF17GFW7Jwb_yoW5CFyrpF
	Z3C34akr4rG3Zaq3sxJr4jqa45JaykXF9rWrW0v393ZFn8Jr1jqF40ka95uryDCF4vkFya
	qr98t347WrWjya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEfOzJUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h5+vGsrpr6bzwAA3+

branch_records_alloc() allocates a perf_branch_stack for each CPU in
armpmu->supported_cpus.  If an allocation fails partway through, the
function returns -ENOMEM without freeing the branch stacks already
allocated for earlier CPUs.

If allocation succeeds but a later probe step fails (IRQ request or PMU
registration), armpmu_free() releases hw_events with free_percpu() but
does not free the separately allocated per-CPU branch_stack buffers,
leaking them as well.

Add branch_records_free() for the partial-allocation failure, and free
the per-CPU branch_stack pointers in armpmu_free() before releasing
hw_events.  Clear the pointers so both cleanup paths remain idempotent.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/perf/arm_pmu.c   | 16 ++++++++++++++++
 drivers/perf/arm_pmuv3.c | 22 +++++++++++++++++++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 1150695..a8d563f 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -916,6 +916,22 @@ out:
 
 void armpmu_free(struct arm_pmu *pmu)
 {
+	int cpu;
+
+	/*
+	 * PMUv3 branch stack buffers are allocated per CPU separately from
+	 * hw_events; release them before freeing the per-CPU area.  This also
+	 * covers a successful branch_records_alloc() followed by a later probe
+	 * failure.
+	 */
+	for_each_cpu(cpu, &pmu->supported_cpus) {
+		struct pmu_hw_events *events_cpu;
+
+		events_cpu = per_cpu_ptr(pmu->hw_events, cpu);
+		kfree(events_cpu->branch_stack);
+		events_cpu->branch_stack = NULL;
+	}
+
 	free_percpu(pmu->hw_events);
 	kfree(pmu);
 }
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0..2d18795 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1397,6 +1397,24 @@ static void __armv8pmu_probe_pmu(void *info)
 	brbe_probe(cpu_pmu);
 }
 
+/*
+ * Free branch stacks allocated so far after a partial allocation failure.
+ * The loop follows the same supported_cpus mask as the allocator; NULL
+ * pointers from CPUs not reached yet are safe to pass to kfree().
+ */
+static void branch_records_free(struct arm_pmu *armpmu)
+{
+	int cpu;
+
+	for_each_cpu(cpu, &armpmu->supported_cpus) {
+		struct pmu_hw_events *events_cpu;
+
+		events_cpu = per_cpu_ptr(armpmu->hw_events, cpu);
+		kfree(events_cpu->branch_stack);
+		events_cpu->branch_stack = NULL;
+	}
+}
+
 static int branch_records_alloc(struct arm_pmu *armpmu)
 {
 	size_t size = struct_size_t(struct perf_branch_stack, entries,
@@ -1408,8 +1426,10 @@ static int branch_records_alloc(struct arm_pmu *armpmu)
 
 		events_cpu = per_cpu_ptr(armpmu->hw_events, cpu);
 		events_cpu->branch_stack = kzalloc(size, GFP_KERNEL);
-		if (!events_cpu->branch_stack)
+		if (!events_cpu->branch_stack) {
+			branch_records_free(armpmu);
 			return -ENOMEM;
+		}
 	}
 	return 0;
 }
-- 
2.53.0

