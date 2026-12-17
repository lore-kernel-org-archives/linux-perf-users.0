Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482462;
	b=p3baglhoEmdqWjUlcxiyg3WMYMdjNddtpxXbwZ/cJTfcbQfLz9s+27pccnS7xCTX//nt
	 3K5dpWcDbMXZIafpEPdxpq6B23v2ROtepRCW4dgkopOtAeMvRjQFZ9lhzE/DcqpqJWYLj
	 WWFXmPl4G+WvjvfqII0Swa57KXNsiczfEUZnbXpN+NyqoBaupZ08Ssh9L476vt9P858wH
	 xb1njxTVuib4ZBQxyw9hUUPh2mRtu/TBqdsOxsu0+umjCQL7M6+U96KP+1TGYv5fV4KDJ
	 PidH4MROYzA3WRzQ7q+7qmMM23x3JE9CVC4tr2yxpS4XhOAg9ft8X3CmEFjoyXg3BuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JCSWmIhhN3Mkg2opgvnQmlgK9J0sa5WKqwI1lSxkmjY=;
	b=nnM93tCDbv2FSuqqaqUyC6L+iysEHKCJzrZ5gNWJHnqE+4jtdAkxFkmC9FUFHbDHvu9X
	 kCNFPBCyoLofSrc2oUiRyFUDaAOa5zohAYixxfxmvl/FtAYLW+NyArE2A4hGhg8BMpxjA
	 RgO7OSvz5OorIjVxcqpnJoUWC3oXVrTtusSyIHjc82Ys/kABtvEz2YNhmp7Xs+7S5sEYG
	 /0WaWPYGOl8XbgpHmLUGxm22kqT9eHqumP+Y8JD8fu2kziudFpfzf31uJYF74HcJmVz9M
	 VEFt8+GbF4b39aE5KlOwce8cRdKIzR8WU9y82ETxPpI9KbaPtpLOeBoFt6nStPBPSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8wWPK4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AEB606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8wWPK4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1460A1F00936;
	Thu, 17 Dec 2026 04:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482462;
	bh=JCSWmIhhN3Mkg2opgvnQmlgK9J0sa5WKqwI1lSxkmjY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=E8wWPK4XGHPaoi+7Jzn7/CuqczXU30AWMnjACf3702GU0kVn2b0AvFVIdK1TkOsM1
	 lJzMO5XUioW8eR6ptaq8q0zCQaXTL2fQ5MN7EkzI9zhG7zcxtUCCkD4g8Giuv6q6l2
	 j3XhZAylu6DgZeA0ESyU//XqOxcf7TpGkI1EOXxjLUdfD8D/igHIYd+dot0PWF+Pt7
	 ErGxxPUmPT6uiSvjA/4xdK0tz1v2THybv/lMU7Kx6KIWJsplAq745R6qulXZKBCVoS
	 Hr7f3c9gthAugoJ6wENY/ILy0faTmbQCMC95lai/TuV5BwHP66AhTIZH/x+S7+NX7O
	 qT8or3enBTA0Q==
Message-ID: <sashiko-outbox-274473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] perf s390-cpumsf: Drop queued AUX buffers after
 each scan
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217042818.923959-2-sakamotopika@gmail.com>
References: <20261217042818.923959-1-sakamotopika@gmail.com>
 <20261217042818.923959-2-sakamotopika@gmail.com>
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
Date: Thu, 17 Dec 2026 04:41:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf s390-cpumsf: re-scan overwrites session->auxtrace and
  leaks logs
- [Low] perf s390-cpumsf: missing Fixes tag for 33d9e1832e52 in
  free_events()
--

commit 37da993daaea649ef90f941e8618280adc29e3bc
Author: dong.hd <sakamotopika@gmail.com>

> perf s390-cpumsf: Drop queued AUX buffers after each scan
>
> When the reader maps the entire file, queued AUX buffers can point
> directly into that mapping. The s390 CPU-MSF decoder retains pending
> buffers until session teardown. Unmapping the file at reader exit
> would leave those buffers pointing into the old mapping.
>
> Drop the buffers in free_events(), before the reader releases its
> mapping. Clear the current buffer pointer and reset the heap and queue
> state so the next scan starts with empty queues.
>
> Keep the per-queue log streams open until session teardown. Reopening
> the sample and counter logs with "w" would truncate them. Since the
> private queue object is reused, refresh its CPU at each queue setup.
>
> Signed-off-by: dong.hd <sakamotopika@gmail.com>

[Severity: Low]
This fixes the empty s390_cpumsf_free_events() stub introduced in commit
33d9e1832e52 ("perf report: Add GUI report support for s390 auxiliary trace=
").
Should this include:

  Fixes: 33d9e1832e52 ("perf report: Add GUI report support for s390 auxili=
ary trace")

> diff --git a/tools/perf/util/s390-cpumsf.c b/tools/perf/util/s390-cpumsf.c
> index c17dbe232c54e..809bc73245545 100644
> --- a/tools/perf/util/s390-cpumsf.c
> +++ b/tools/perf/util/s390-cpumsf.c

[ ... ]

> @@ -995,8 +992,34 @@ s390_cpumsf_process_auxtrace_event(struct perf_sessi=
on *session,
>  	return 0;
>  }
> =20
> -static void s390_cpumsf_free_events(struct perf_session *session __maybe=
_unused)
> +static void s390_cpumsf_free_events(struct perf_session *session)
>  {
> +	struct s390_cpumsf *sf =3D container_of(session->auxtrace, struct s390_=
cpumsf, auxtrace);
> +	struct auxtrace_queues *queues =3D &sf->queues;
> +	unsigned int i;
> +
> +	auxtrace_heap__free(&sf->heap);
> +	for (i =3D 0; i < queues->nr_queues; i++) {
> +		struct auxtrace_queue *queue =3D &queues->queue_array[i];
> +		struct s390_cpumsf_queue *sfq =3D queue->priv;
> +		struct auxtrace_buffer *buffer, *tmp;
> +
> +		/*
> +		 * Drop buffers that may point into the reader's mapping, but
> +		 * keep sfq: reopening its logs on the next scan would truncate them.
> +		 */
> +		if (sfq)
> +			sfq->buffer =3D NULL;
> +		list_for_each_entry_safe(buffer, tmp, &queue->head, list) {
> +			list_del_init(&buffer->list);
> +			auxtrace_buffer__free(buffer);
> +		}
> +		queue->set =3D false;
> +	}
> +	queues->new_data =3D false;
> +	queues->populated =3D false;
> +	queues->next_buffer_nr =3D 0;
> +	sf->data_queued =3D false;
>  }

[Severity: Medium]
Can a second perf_session__process_events() scan overwrite session->auxtrace
and leak the retained struct s390_cpumsf and open log streams?

When a session is scanned again (for example via perf.session.process_event=
s()
in tools/perf/util/python.c), __perf_session__process_events() re-encounters
PERF_RECORD_AUXTRACE_INFO and calls s390_cpumsf_process_auxtrace_info().

That function does not check whether session->auxtrace is already set, so it
allocates a new decoder and overwrites session->auxtrace.  This leaks the
retained sf, sfq objects, and open log streams while reopening the log files
with "w" and truncating them.

If a later scan reuses sf without re-processing PERF_RECORD_AUXTRACE_INFO,
clearing sf->data_queued and queues->populated without re-running
auxtrace_queues__process_index() drops index pre-queuing and leaves trailing
auxtrace records undecoded because s390_cpumsf_flush() is a no-op.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217042818.9239=
59-1-sakamotopika@gmail.com?part=3D1
