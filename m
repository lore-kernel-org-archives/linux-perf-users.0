Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212750;
	b=liUNHx2hy6Ip1G9LDd+MGfmtn0I7aKEgVSc5EuMv+nXwnIwNP3VRaVAOVBtkvO0dDjy6
	 8WWDHvxWaWGkUGSZ57ZfVNOdGRlV4Pb7joZ9JJTVligHlegBaM2J8ftND7f3i+zhWFGq8
	 4C81ImywCMWuK7wQz9vbXZ2ColSXZW9WlMUmdSFSMdhb8etyysIC1QzqNoj4akOzfo2sB
	 uRsCNpo5CQBYRtdnPcwZUlpXa6nHi8gvhwCFsLKR/x55SVdjmthYBJtjLUBdWUgFJL9Zj
	 U42a7VUhWFbjSc8uLPL3NuCbbWNP2YLaOt1re0P1Dff4Fk2oZUzSDj8gUYcAI+2PntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
	b=A2bsbV5wsaNA+5tUryg82e91YRHO9w510PeaifQn0EcqhIyfJJHAJC3lLkPI2F2nDKNq
	 RBG2k3yu+8diUAuKQMVU+ezcBUXAklZ+0tZCTwx2+EHHRR6+bLZruEbgecDGQUexOGZrX
	 3HkcUrECmu7bsYWT77q5n8gpJURAtiLdfGMXsZesHyzZkWa6BpV+rFH6ljXobGnMpumPA
	 JNvEP/GpEImorXqSMdMdVZBU1lkpEkuB193alT3Kjui2p3SWpnOmtr4iz7TC1Zcd1gORQ
	 Salpm8RqXop80QU8Sv4P0FYg60yhS+/rjz4LzQVQqRraT/PgPna1REQsPQyI2q5al0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/WEeOpC";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95556606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 11:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95556606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/WEeOpC
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so6118455a12.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 03:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212750; x=1796817550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
        b=d/WEeOpCj7rY0L2EKmQ9237YhvNIyER4SG8w1cm5zrFgzJmf5DiEExL8BRcPEwFBrx
         IDjwdhovtt2QPzwB8B6Y/rXTtu/iT4P/li1KwHnmLB00KO5cwWHhHEv7Ztar+eB++2bb
         wibaOI1EhdPrMZyQWkIAqwgicwVup4a8OnnybJdWRlG/CfBtc9MBWc7PkXWJNDKsm28z
         5Z/zJrCpvMaDrGaxrH+JLygf8aDN5xvxfHtk6nqnTHffY3XFKBjTkH9dfZ50MUUSu3bC
         3mTIhIMNa6sXPW2nxhp7gxaRrlYZe4525XXGdf5uXqi+zCNNkkCeAJaGj1WK7j2BXxd3
         9shQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212750; x=1796817550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
        b=rjptTxFNCFI40T0Ky4y+mcxqB5W5zWZJ0OG2pTkCRZrc4Fz09Kdq2+1ptTFQZqkXiB
         w9YzljmxF464LHBE20DKcaOj2PycL1a9uBpHv/AXVcuz4n28O1TTI2UwpvwJ/IRH33sX
         aZr85rogBj0TjVwGHJunh8LWbwiQAnTb6Id4wCyhE/Il+9CyX9t3HyT4UGEBCu40hkdX
         t/nuLqNjW7NdfI2JHAFOBKPzl5L46i1eirWAD67RQOFto4DJwrnexPMiBCgtVHAbEUtZ
         cTVySg+H41ChvqSHhgPR+KDlV7lmSi4qVQFGLShH8U/rDmaNhH0Ry7YUzna6d0VqZzrf
         9Mxg==
X-Forwarded-Encrypted: i=1; AL+hErEAxs1MMlSJ89YT/Yia3o3tidKEj68NbXqx12k8+eBlG/nWji0Kqpujvj93uX4wkEmnSWDfhnxiJMBb/0lOYkgB@vger.kernel.org
X-Gm-Message-State: APuU4Z90ByUq84FGeW6cHO9+X0IvoAZokP88K92FT+KhfjgrNqL4LgcD
	Tvrf8szqzvVfoxqMQeHd+QKP0mkG5u9qpXhU/7DgY2zD3SleDqhClbY1
X-Gm-Gg: AZFdTZec/CJwW81DLyZ8SQvlJFU4hPCxtZrSSfujZ1fOQ8n7pXIOObSwidzIDnMaoCa
	IbHUuPa77TtgP2PGbEQNToETpOl+3VVhYjlYTBDgbreqPSfBWdXcJ99ZPG1EeTUo1egaWZlKPo3
	2KKmlc5z1lUqAs7SRRt6jFFfEQMkvglcewMyThFTYWxk8vfnJte2YiDtUtgdsP158uptZx7Ir8D
	e0lka+tkC72QbG8BpP7k7h+Vr3jVzRKDW5C2l9so++fFPcYXR/DQw5hS4WDWq/ugIivwy5LaVlt
	nIQqlqIL7yzFfzdEJaE6hDw4LkU4LKVgnmTw7x8WdDWxrfz23eLNXUArIcJWFOVEUN4yUiOvnQB
	LaARA0Ov0s1HDDyVAIEBxlAf50GG5TlyH+Fn0UC2K20qFYak+KhwVZHqqR24MOQm4qcEWQmjLb4
	AGSoSKkzPDYIR4/HSrqglBDK1aTzHUVLsw7ynPz8ggbGucNFcmahMney3VmMpk+UpOH2AWqMFiW
	YLKYObxC54R9a57oO4WHJJ0Wzq9dVez2wqvBBSbWUp0LKElyxAbgoXpTXp0vVsqp74VgAptAePR
	0cs3NbLb0SA3EzVSVA6gGblVBj7a0AfTON3rH3NsgB3EIBBSWiW/W3EF
X-Received: by 2002:a05:6a20:4388:b0:3f9:ceaa:903 with SMTP id adf61e73a8af0-4014de5bd1amr42610111637.49.1796212749741;
        Wed, 02 Dec 2026 03:59:09 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:09 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v2 0/2] perf/core: Fix kernel page size leak and espfix hang
Date: Wed,  2 Dec 2026 20:59:00 +0900
Message-ID: <20261202115902.586760-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch 1 stops exclude_kernel events from getting a kernel IP, which
PERF_SAMPLE_CODE_PAGE_SIZE turned into a KASLR leak. Patch 2 fixes the
endless page table walk on a bad pmd (espfix), which events allowed to
profile the kernel can still hit.

v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

On data->addr: I found no way on x86 to get a kernel address into an
exclude_kernel sample. Breakpoint addresses are checked when the event
is created, and user mode faults on kernel addresses don't emit the
page-fault software event. On riscv and powerpc that event seems to be
emitted before the kernel address check, so a kernel data->addr may be
possible there. I haven't tested this. Should it be fixed in those
fault handlers, or with a generic check?

JunYoung Lee (2):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
