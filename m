Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797486274;
	b=yKt7eQcLDVdGQnq4THl9svC/x+YUZmtHSqxS6NvPpiwWqSms/aaXAKBy8hCOzpcPLkBu
	 ly6Rdvc6IOX1VQbiQwfoKt9jyGq8z1CmvEjjvWeBJLuQG39wnuTLhXf/E0lxK3FI7sqVI
	 kxPzlNxJNHKxgrF03xPJ+zPk3lnG7LqwtJQJrXaR0ckIcuKZy4G1Gpyg/cbMhyCr5M38H
	 UVssedmH0mbhKH+l7ngPso90I1Xt1BAkRq6hcaiD9+q2gnOW1RNcpHiszWimeGKryPRci
	 /iHsGiMHLAAbGBRpr8K0BKPbYb/+GHfowFZfs0s1xtIplrLrevmOoAfhOrF8teiDLBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
	b=GykAZ84Knc0k2G+cC7h6DtGr/AyOqYSlToBFStybFsd0K0x1u9O5W+sWvi/FovDRhS+i
	 Q2+SJB6jpJC45R+7qKMAJxqcXCfGz5J62/ty3TSaQ6Rb6HsinadEFxe5Db4nFUewJgqp6
	 xBeYL5v29QE6tATpcARLYZHb3mKMiLAFR4VUVuwAyfkvt4BiQNTsql7OK00QqjKBvPONn
	 p2wMzViW3fT+zNctMJvjI0XBJxHOE+1JVRlHynxoLfEaDCX1JGQbN8g5ZNVINGI6GSz6J
	 Y+EikMXHVQ26J83FG9GW1wHYPPqNs/tpIJg9J/3qAOxmCppiFQKKm9MuT0m6FySTHUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tshFeoI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2B7606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tshFeoI1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso578909eec.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:44:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797486273; cv=none;
        d=google.com; s=arc-20260327;
        b=CTftkL6+A8NfcDFm6KvD//SonmqxiphxbUTGYmk7gXqnofK1D15PWNuYsCrnZKV8T9
         kAuVoNbcqLHZJznRcXPaDZEhMSMZyFOkGa4i1MDsNHPbeNGnjO7qPjmOsjmZtjdNQUqP
         wkeppyftTWN6opy0eqDgtagp0JkV8+yLH39l4vhF93Tc8c/Cvwcn+t7vuIZGLhxHNKgO
         bvONgUBcikyLnOuV269y1z6i+Vlv9luNYXB8uUwWfpiO8DgAvFOopWS2BrwbaOGoSjKj
         UD3nyXu2o4PNcmXqJWYaq5Tadz2FcwlHr6iHfS1cbrZdpMMtwhkOL7NSSf1jkJyL3Tcy
         ENcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=WpZl9nf+JQZjZQs4ZVvAyAI627GXmpBOP/ZggVAHMKxGyM11olhcUn7xIy7aq6Pv5Q
         luN+qyDiDdHSk9B5/lAwjc/YcfHorle5IeDbD3bJ5tHhXcHUxTUr+DTuGB9/myhPMfvV
         zXYit9WTxxX3Jv3HRZ+ShE9Szyviy6m6AQM8dV5y7Gi2cjoDw+ewq1omMKf+fWIbBZL2
         HN+jRXxnthXFm/ECOyTj8ljKjrKYn29gTVjrSOByr2ufha4AKWbo+nHofAyph+2qb4re
         An0nEy5DNOVhIQT1015CIbWvL1JSOrtsDKJwyz0x/Loj1aolTAUFumY664AGfRbH46nN
         TL6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486273; x=1798091073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        b=tshFeoI1aqxUBntGZZNqfxpLrLWX9ggVtJ0yRwZv9P+9VTb3mQ8GFvzJ2kEdmgN41E
         vXnhj4ssqODjNFpu3Hmx5ee7YVJCI82d6k6cQcAyt1ozz9Tm4g6skwCe19QMpCoDnJSg
         fZeiMD3jwcTjNrrHPt2FX1ozajr2lGqKc0OuQ8KRkpK5DVczY2Rk2HSJes5pTLVTY1Ta
         H4R7lP9TIULVee2QdJQ2MWG52I6pKz4TNRWC7/Dhi52LpvpMnXKW3Z4IYcbLNXEJH5hb
         /Gxc634MgSheabbmzeVweRtw+AtQ5ibJP3wyLLf1clGcUgujpSYQfhE3MdqedcOyuirN
         1xJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486273; x=1798091073;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        b=bK/I6IEbSdN/HpmI/NWfa3KgoeK4VLn2QookxHk4ZGBR38yr9V3jKgf0w7UtYz6kTt
         vQbci/Dv4VkPF9YSbnOtF7N7wNHTOGW7b2ASj/DYaG8OzF9f+FzqY3JLq3fnZZUX9BmH
         RncnVdjPmMoWXxCCREGuMUrXzDQdGnK6Cz2lrWq7LveBLdtYt3ZfDlhrHOsO2M44oTZD
         wt6aZU2omiRPFTKk+4Hjzp6L/9Dggj//2mk8wsxoeCY96MJ/m3o+RUSNgMI5T6MyQzmD
         fvjYQ7q8tms9XA/H1CLtQESq//gIBIOt1V7hPB81NhmT/kW5Y/4QUwLwxebL8CsL90th
         qBKA==
X-Gm-Message-State: AB4q+uE1agTBsLAKmEf1f8bNh4yRQklbTsT73tGyznjthSIAo/eDVujx
	TnkPNBrhjPr/xgz2AP8sc3bvNt/h96cyjVgCOrQAbBeHcPDmIm+WfBT58GVXFE+/+nme2kUTmb5
	RRv8nEaYFDEIzMq/CnwYNdTMGhpTf1vAtglQ0
X-Gm-Gg: AZFdTZcYyMZA3kJ7Axdz0U7n8HhKmntWJaNqVafU/JDj0YnvFDPUHHwxNQhdD86Jj7H
	tZzv2pusu/U4Czvw+1R7D/+LuynkdaV7QLSPxpGfgpBRn8kduYIgAc9Il7PhIKSCfAEjX4z4Wxn
	5wHkjyBKvZEWeSOakPvDlPTnqPuoBryIruJkibXfyVknHQQhGesB0m0DQVP4/3q1UHVVFrVkD2C
	77uXJrZQaWKOZ26c33bSfy+S2WdNdiu70PN8LMeZlpPOAGsx3VaMdjRpkRQLgd+a6wMG+yPzyIA
	BXH7KwLdiq3SurpiOs39g4dVLg0CbR3T9bdZCwCJ1MQHulUnzuDfgdiR8Rhv7EmfQZU5w7C6/qk
	feEyTLzIjK32xA4aPwQUDCXRE4TWXyzRcFpk6ShfPtHeHgEWBkm6NnmFtDQ==
X-Received: by 2002:a05:7301:5781:b0:386:aff0:6109 with SMTP id
 5a478bee46e88-38a72209d79mr760281eec.2.1797486273131; Wed, 16 Dec 2026
 21:44:33 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217042818.923959-1-sakamotopika@gmail.com>
 <20261217042818.923959-2-sakamotopika@gmail.com> <sashiko-outbox-274473@kernel.org>
 <CAB7hY0qwxaHc-9uU7OJaARdzguVBv5kfLDtOzkPpmUWi2gzX-Q@mail.gmail.com>
In-Reply-To: <CAB7hY0qwxaHc-9uU7OJaARdzguVBv5kfLDtOzkPpmUWi2gzX-Q@mail.gmail.com>
From: =?UTF-8?B?6Z+p5qCL?= <sakamotopika@gmail.com>
Date: Thu, 17 Dec 2026 13:44:21 +0800
X-Gm-Features: Aa3M54pEmAyJyAhVzUG0f_UxNeZDNNutg2dJevJxg9rBjTa0tbBqgbmY8F4vyWw
Message-ID: <CAB7hY0qZj6JMG1U-692NSg_QTk=tH3AV-wTQ3sPfi7EW871y8Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] perf s390-cpumsf: Drop queued AUX buffers after
 each scan
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. I tested two scans of the same synthetic
indexed CPU-MSF file on x86. Both the baseline and v3 processed
AUXTRACE_INFO on each scan and produced the same sample counts. Both
also left the old decoder=E2=80=99s log fd open and truncated the log when =
the
second decoder reopened it. That behavior predates v3. I=E2=80=99d keep thi=
s
series focused on Bugzilla #216995: drop queued AUX buffers before
unmapping the file at reader exit, and handle the decoder replacement
issue separately.


=E9=9F=A9=E6=A0=8B <sakamotopika@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E5=91=A8=E5=9B=9B 13:41=E5=86=99=E9=81=93=EF=BC=9A
>
> Thanks for the review. I tested two scans of the same synthetic indexed C=
PU-MSF file on x86. Both the baseline and v3 processed AUXTRACE_INFO on eac=
h scan and produced the same sample counts. Both also left the old decoder=
=E2=80=99s log fd open and truncated the log when the second decoder reopen=
ed it. That behavior predates v3. I=E2=80=99d keep this series focused on B=
ugzilla #216995: drop queued AUX buffers before unmapping the file at reade=
r exit, and handle the decoder replacement issue separately.
>
> <sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=
=91=A8=E5=9B=9B 12:41=E5=86=99=E9=81=93=EF=BC=9A
>>
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] perf s390-cpumsf: re-scan overwrites session->auxtrace and
>>   leaks logs
>> - [Low] perf s390-cpumsf: missing Fixes tag for 33d9e1832e52 in
>>   free_events()
>> --
>>
>> commit 37da993daaea649ef90f941e8618280adc29e3bc
>> Author: dong.hd <sakamotopika@gmail.com>
>>
>> > perf s390-cpumsf: Drop queued AUX buffers after each scan
>> >
>> > When the reader maps the entire file, queued AUX buffers can point
>> > directly into that mapping. The s390 CPU-MSF decoder retains pending
>> > buffers until session teardown. Unmapping the file at reader exit
>> > would leave those buffers pointing into the old mapping.
>> >
>> > Drop the buffers in free_events(), before the reader releases its
>> > mapping. Clear the current buffer pointer and reset the heap and queue
>> > state so the next scan starts with empty queues.
>> >
>> > Keep the per-queue log streams open until session teardown. Reopening
>> > the sample and counter logs with "w" would truncate them. Since the
>> > private queue object is reused, refresh its CPU at each queue setup.
>> >
>> > Signed-off-by: dong.hd <sakamotopika@gmail.com>
>>
>> [Severity: Low]
>> This fixes the empty s390_cpumsf_free_events() stub introduced in commit
>> 33d9e1832e52 ("perf report: Add GUI report support for s390 auxiliary tr=
ace").
>> Should this include:
>>
>>   Fixes: 33d9e1832e52 ("perf report: Add GUI report support for s390 aux=
iliary trace")
>>
>> > diff --git a/tools/perf/util/s390-cpumsf.c b/tools/perf/util/s390-cpum=
sf.c
>> > index c17dbe232c54e..809bc73245545 100644
>> > --- a/tools/perf/util/s390-cpumsf.c
>> > +++ b/tools/perf/util/s390-cpumsf.c
>>
>> [ ... ]
>>
>> > @@ -995,8 +992,34 @@ s390_cpumsf_process_auxtrace_event(struct perf_se=
ssion *session,
>> >       return 0;
>> >  }
>> >
>> > -static void s390_cpumsf_free_events(struct perf_session *session __ma=
ybe_unused)
>> > +static void s390_cpumsf_free_events(struct perf_session *session)
>> >  {
>> > +     struct s390_cpumsf *sf =3D container_of(session->auxtrace, struc=
t s390_cpumsf, auxtrace);
>> > +     struct auxtrace_queues *queues =3D &sf->queues;
>> > +     unsigned int i;
>> > +
>> > +     auxtrace_heap__free(&sf->heap);
>> > +     for (i =3D 0; i < queues->nr_queues; i++) {
>> > +             struct auxtrace_queue *queue =3D &queues->queue_array[i]=
;
>> > +             struct s390_cpumsf_queue *sfq =3D queue->priv;
>> > +             struct auxtrace_buffer *buffer, *tmp;
>> > +
>> > +             /*
>> > +              * Drop buffers that may point into the reader's mapping=
, but
>> > +              * keep sfq: reopening its logs on the next scan would t=
runcate them.
>> > +              */
>> > +             if (sfq)
>> > +                     sfq->buffer =3D NULL;
>> > +             list_for_each_entry_safe(buffer, tmp, &queue->head, list=
) {
>> > +                     list_del_init(&buffer->list);
>> > +                     auxtrace_buffer__free(buffer);
>> > +             }
>> > +             queue->set =3D false;
>> > +     }
>> > +     queues->new_data =3D false;
>> > +     queues->populated =3D false;
>> > +     queues->next_buffer_nr =3D 0;
>> > +     sf->data_queued =3D false;
>> >  }
>>
>> [Severity: Medium]
>> Can a second perf_session__process_events() scan overwrite session->auxt=
race
>> and leak the retained struct s390_cpumsf and open log streams?
>>
>> When a session is scanned again (for example via perf.session.process_ev=
ents()
>> in tools/perf/util/python.c), __perf_session__process_events() re-encoun=
ters
>> PERF_RECORD_AUXTRACE_INFO and calls s390_cpumsf_process_auxtrace_info().
>>
>> That function does not check whether session->auxtrace is already set, s=
o it
>> allocates a new decoder and overwrites session->auxtrace.  This leaks th=
e
>> retained sf, sfq objects, and open log streams while reopening the log f=
iles
>> with "w" and truncating them.
>>
>> If a later scan reuses sf without re-processing PERF_RECORD_AUXTRACE_INF=
O,
>> clearing sf->data_queued and queues->populated without re-running
>> auxtrace_queues__process_index() drops index pre-queuing and leaves trai=
ling
>> auxtrace records undecoded because s390_cpumsf_flush() is a no-op.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217042818.9=
23959-1-sakamotopika@gmail.com?part=3D1
