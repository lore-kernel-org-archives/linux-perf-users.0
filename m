Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228345;
	b=WYtsWfmFKy4u44vSzUrpuwhlE0RTVA+aRaVDP/AyyzkGy98ppwtytW1qMVr3pBTBc3LC
	 VYZl6GXtBKNgo+NeztqOMuBENHkBIj6PQRbiPivLJL0tsF4aSPWBpTlCyO6XNQVmN9xBB
	 u1QnJJzHkEYrJI45QOiCVsg1IM4MYWN8Py2y/iqu6YkiPqBxiKc8b6q3FNNTMcCJYhSbP
	 TjbHT/XsH0vkMLp+uHkuXQtEKPujunQ6+V15dEwio+GIOI3Sz+n+YpmuIq7D+CCINlKoP
	 1NQ/MDw3uZgvJdqmXJXqDiLqjtrqwp/keuAXrsWF18arTU4oZ9IwfUiFYGpDNOegQ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kW+b9vSR2B0Wt8fSmKckT54Fs34C7Y5px8HdR/3rT60=;
	b=mw+BDpFjKuOJ5u3f8LskG5YBYXrnulZKtYXbur4UDhWM4uLmP4b+9bajQ6CfsukrXIMb
	 8mkiOcjUc5VaRk7hsOByXbGkahcU9MsaeXZ7t5t64jAVfUUUnW2OcgKqSsf6I2UqPlfvW
	 Cz5a2UG5qtzCrUEok6w+DfUBRNH7uwJiITZS1drA3P737AMJwgT6neZTzQXS7CPe2lpIX
	 g1eEgwJhpQUdRMmdSK5oDvPZ10CCznbB7s5Dw2wHA69Eay2O3dZGuTdn5uqa2VD6Q/uhB
	 Rjz5oIlYRrGTtsiTH+KoqdqJTTE2kKclazOrQF+XMslukppc7Znar14gKe+wNVz/XEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiHhVj7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66ED606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiHhVj7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B421F00936;
	Mon, 14 Dec 2026 06:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228344;
	bh=kW+b9vSR2B0Wt8fSmKckT54Fs34C7Y5px8HdR/3rT60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TiHhVj7jGT5zgDvDagoY0vx/TeBEE8tdmzqTVIls/rfE2C3sPnFSd5i9dhXTc9wWd
	 gvD2UnES7uT5jNnqNQpDcrLElLOFy9Ru2CSpzpiQGQIbfhACBpqFKbX64mH7Hij3HJ
	 HPR9GzfWkVhyjqa7vA8wSzqden9f9DZBrTinIIFNfFL1ZB2WoAS7QwqEqt/AFyRtP7
	 BixBM7Xb6aDVu3PLivELqxtoyOwseKJFLVVD6IS4X4Q6e1toGDx7rNx1JHW+084juQ
	 Pys11wH0SXOh1cU3lO7V4eKulzMefrgcT8w8mAnTBvUrWOg1tspImXJMAMyXGhd4kK
	 H44DSvXgCsKxQ==
Message-ID: <sashiko-outbox-267878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/6] perf stat bperf cgroup: Cache leaf-to-ancestor
 cgroup mappings per CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214055428.1575757-4-irogers@google.com>
References: <20261214055428.1575757-1-irogers@google.com>
 <20261214055428.1575757-4-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:05:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: ABA task migration race can poison cgroup v2 ancestor
  cache
--

commit 57dd42bef414cd3cb9d0d475e1bec94b01c727fb
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Cache leaf-to-ancestor cgroup mappings per CPU

This commit adds a per-CPU 2-way set-associative array cache (cgrp_ancestor=
s)
in bperf_cgroup to map leaf cgroup IDs to their monitored ancestor indices,
avoiding repeated ancestor walks and cgrp_idx hash lookups on cache hits.

> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/uti=
l/bpf_skel/bperf_cgroup.bpf.c
> index db1593c27e808..6d2ef9cc9f436 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c

[ ... ]

> +static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors=
 *out)
> +{
> +	struct bperf_cgrp_cache_set *set;
> +	struct task_struct *p;
> +	struct cgroup *cgrp;
> +	__u64 leaf_id;
> +	int level;
> +	__u32 cnt;
> +
> +	if (use_cgroup_v2) {
> +		leaf_id =3D bpf_get_current_cgroup_id();
> +		if (leaf_id =3D=3D 0)
> +			return 0;
> +
> +		set =3D lookup_cgrp_cache_set(leaf_id);
> +		if (cgrp_cache_lookup(set, leaf_id, out, &cnt))
> +			return cnt;
> +
> +		{
> +			struct bperf_cgrp_ancestors tmp =3D {};
> +
> +			/*
> +			 * Use bpf_get_current_ancestor_cgroup_id() rather than
> +			 * BPF_CORE_READ() so cgroup v2 stays compatible with
> +			 * lockdown=3Dconfidentiality (which denies
> +			 * bpf_probe_read_kernel()). Re-check leaf_id before
> +			 * caching so concurrent task migration via
> +			 * css_set_move_task() cannot poison the entry.
> +			 */
> +			tmp.cnt =3D get_cgroup_v2_idx(tmp.idx,
> +						    BPERF_CGROUP__MAX_LEVELS);
> +			if (bpf_get_current_cgroup_id() =3D=3D leaf_id)
> +				cgrp_cache_insert(set, leaf_id, &tmp);
> +			*out =3D tmp;
> +			return tmp.cnt;
> +		}
> +	}

[Severity: Low]
Can an A -> B -> A task migration still poison the cgrp_ancestors cache her=
e?

get_cgroup_v2_idx() calls bpf_get_current_ancestor_cgroup_id() on each
iteration, re-reading task_dfl_cgroup(current) every time.  During
trigger_read(), rq->lock is not held and interrupts are enabled on the local
CPU, so css_set_move_task() can update task->cgroups concurrently:

CPU0                                 CPU1
trigger_read()
  ...
    get_cgroup_ancestors()
      leaf_id =3D A
      get_cgroup_v2_idx()
        level 0..k: ancestors of A
                                     css_set_move_task(): A -> B
        level k+1: ancestor of B
                                     css_set_move_task(): B -> A
      bpf_get_current_cgroup_id() =3D=3D A
      cgrp_cache_insert(set, A, &tmp) <-- caches torn ancestor list

The post-loop check only verifies that bpf_get_current_cgroup_id() still
equals leaf_id, so an A -> B -> A migration caches the torn ancestor list
under A.  Unlike the uncached walk, that poisoned entry persists on the CPU
until evicted, misattributing or dropping deltas for later tasks in cgroup =
A.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055428.1575=
757-1-irogers@google.com?part=3D3
