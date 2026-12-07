Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612319;
	b=GQY0cJ+8csAdEvFt6LZZC58aA3L6t+SHmV7/eAENDsVHYbm0hsitQFQjcUtDOIVuVkTa
	 /LJNROIzRqIFvb+ilLbRNo4kq42aM7/7Oxq3jd3jvWZVoSELNX8l8fYXLELyeGjEUs45A
	 tBEoYGwxjzptWXH1hmjlO2RTpsC1WISym3SV9xHsLqmBumbSI2944PxAoqWJwt6+lc8rE
	 1wxkmx5aXwUcdlnrrgD0lTtVpUWvzSaM3gol6uGdX7xweYQEJZm5gDqDhDMLSBRCy5m65
	 Bn4oJL8eoAXSlx8ZloE9Uq8MMwN3UvyB6pXWjcbZtU2eedK97fPkeoGt7i/ctX+sVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612319;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=wQwD964JH4O4arNe6VPQn1cqr1VWFMv8+48BtVCpJ/NwX7fx+QMtiaSUKEUy24jHsJJ5
	 1K105rlVItpOxxifQghaXBO3HfNXBmCxbCG9oejMD1i7iuP9U6Ml0vV7D/ZGJ06VNDFrx
	 CHY2b/+JlgaeVHJ3ENxy6L5heS4uevaIsu8ubxYr2a4ltNevhhspPCVlL5VKiWRmefe91
	 AH/FqZiFMqch9NeLLl++u0jqXA2SU3RKopr91+YwhEcGfpFF8QfrD60P+sbltcgM+IwOV
	 2GAJMs+Iwbkq5lu+loJKj2zXVmXyNLq0q2/02EOeHvm96lZwVkBuXmCCbJqakSKiyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=Jc9BU7z7;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8A0606A330
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=Jc9BU7z7
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796612319; x=1799204319;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:x-thread-info:subject:to:from:cc:reply-to;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=Jc9BU7z7lAOS46oqUUzXhA21vvWFq9E5J8uL4rNCTDnF+uyCrYQqaMkgclE/gYwkOTVjNz8BB/0QyXDbOLlCA4bwRALK4aMRMWLOOK/JggDOen7Vw7QW/xvqE6uWu/smeGWS4jspIYQsuzol9wTjbSZisxSdNc+H/WsFmVJ0h2A=
X-Thread-Info: NDUwNC4xMi4zZDdlODAwMDE0MGE0NTYubGludXgtcGVyZi11c2Vycz12Z2VyLmtlcm5lbC5vcmc=
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6IltdIn0=
Received: from LenovoSlim7ProX-1.. (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 224CE2CE00BE;
	Sun,  6 Dec 2026 21:58:30 -0500 (EST)
From: "Nabil S. Alramli" <dev@nalramli.com>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	kees@kernel.org,
	akpm@linux-foundation.org,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	shuah@kernel.org,
	oleg@redhat.com,
	elver@google.com,
	brauner@kernel.org,
	tglx@kernel.org,
	dev@nalramli.com
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN / POSIX_FADV_UNPIN
Date: Sun,  6 Dec 2026 21:58:24 -0500
Message-ID: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hello mm / fs / fadvise experts,

This is a request for comment on a patch that adds two new advices for
fadvise to allow a userspace application to pin certain pages in the cach=
e.

Under memory pressure, the page cache becomes a bottleneck and pages
constantly churn, leading to a major reduction in its benefits. Certain
userspace applications may have some intelligence regarding what pages ar=
e
important, and can help influence the decisions that the kernel makes to
improve performance in such a scenario.

For those situations, I would like to introduce two new advices to be use=
d
with fadvise. With POSIX_FADV_PIN a userspace application can tell the
kernel to permanently keep certain pages in the cache, thus avoiding chur=
n
on those specific pages. This is achieved by incrementing the refcount of
their associated folios. When the application is finished, it will use
POSIX_FADV_UNPIN to decrement the refcount and release the folios. A reco=
rd
of pinned pages is kept in struct task_struct so if a process is killed
before it unpinned the pages, they will be cleaned up automatically.

I included a sleftest to verify the perfromance advantage. The test creat=
es
two sets of files, pins the pages for one set, and leaves the other set
untouched, then performs IO operations continuously on the two sets for a
period of time, and compares the number of operations between the two set=
s.

I executed the test in a qemu virtual machine running this kernel patch
with 1GB of memory, launched as below for example:

```
$ qemu-system-x86_64 \
  -m 1024 \
  -cpu host \
  ...
```

In the VM, we can run the test as follows, and normally, the difference
between the two sets will be minimal:

```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     5630393=20
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     5667498=20
```

However, once we introduce memory pressure, by using a larger buffer size
for example, then we will find that the pinned set significantly
outperforms the non-pinned set:


```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     1447001=20
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     3283220=20
```

Is this a valid approach in your opinion? and if it is, what would it tak=
e
to have it incorporated into the main branch?

Nabil S. Alramli (1):
  mm, fs: Implement page cache pinning in fadvise

 include/linux/sched.h                         |   9 +
 include/linux/sched/task.h                    |   5 +
 include/uapi/linux/fadvise.h                  |   3 +
 kernel/fork.c                                 |  69 ++
 mm/fadvise.c                                  |  54 +
 .../trace/beauty/include/uapi/linux/fadvise.h |   3 +
 tools/testing/selftests/mm/Makefile           |   1 +
 tools/testing/selftests/mm/fadvise_pin.c      | 967 ++++++++++++++++++
 8 files changed, 1111 insertions(+)
 create mode 100644 tools/testing/selftests/mm/fadvise_pin.c

--=20
2.43.0

