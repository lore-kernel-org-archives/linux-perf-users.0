Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999507;
	b=dJaZa/D4XVWyxRKCQ0dmbIrZfAkEX4ws7ZyYjWXxUIpKrIZ9gVupoJMOflqJjME5ICm1
	 RoTZ5/h8sjaKeBcpg6AHFcixM850smkDSggNQOOqFjX2hVAwDJ4tkg4+1nKI96gXCVncf
	 JFLZjEjPRB8w3318dt29stnHh25UJivfDJDky6+//NY18grCxV3cBpafwke/9I6Z9p9ml
	 uMrvthle6hyXdcvUQEUqI8rRuW1jpBTBfTbsYqlbG8g5ocCzMRUYcICK4OP1H290sPxIZ
	 8cobxwzRtVINSkcQtisleJpPdjAHtMRZotmquVg8VxSO7rkQtigGwCn/lweRglPYZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7ZfUOQNC4z1S8dxXHuDGJDVSbgImipVZer5gxnPGdZY=;
	b=aYjcj0kgw+gT2exe/r89z+y7rxoOe6i8EyxtHzP1CMDyOTScl48MH7yb7PSeAlLC1J/R
	 la+oB8VH2x7B+tVOnu5qjPeHBGOsSUtpryhIw59QNiiEkpjWy9n3fCkXqYn+jUNJeRmOY
	 PeYUwIhaTxrQ3uWCp+KayJa5vFnzyhWAgLKo82ynZyAFf9tZM/NXSxgXOXy6fFXmIqWWw
	 OsEnq3d55K4jF95SqqSEvg+gGB4Hi7JCGfxS3IftCx+0aatnBZbevH1D940F72+83bBbO
	 cgINozReMcjJYHvNFpTXAnF8HRBbNsl7gtp6vTJ2/g9zK5RJeQTET8O1+0RCixt+cpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfV31+4D;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEEC606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 00:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfV31+4D
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso8753917eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 16:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999506; x=1796604306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7ZfUOQNC4z1S8dxXHuDGJDVSbgImipVZer5gxnPGdZY=;
        b=IfV31+4DgqE6p10SXhpbyMXW5GkJQtAuLWJtqdZep2hZDHucdS62g+5m3JZ50P5yY1
         psnOFP6w2D9qgf4GSFTyo2XFZNF5Ma7MXMoWSpCwsT7M5drgtL+IVI4OF4Ii3UAZ5ZRk
         mXnaeKRT9i625EWm4T4zg3gCtrsYd89Goh0RzK/uBF/c6rhKm95KzigIbEHuHYiuen1K
         5AK4CpbFxzg0hZ2fGjMCIoM9FWivTd2OPRMe9mpGJi1utDyDtN0vNM7hK+7CODZHrCJc
         ToLDItLthpt8dGUQ51BLSr3N2NenYGRs3eMArRqePopslJpLnq1x5UBqxlVVrHsQ527n
         UTbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999506; x=1796604306;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZfUOQNC4z1S8dxXHuDGJDVSbgImipVZer5gxnPGdZY=;
        b=Nen4RqRtObCwSXyFTppq+zpviHVJjBtaWWIPximRuvno06sHAkUoUI4VjyTVjOHEL3
         nyRRheWV+KLHaHKe0NXc22u73k1vN0qBUr8fpiYAXp67vOFfgs0UE8RaJHSnEi+HDkoQ
         BBFz/0rpQwzbEWqixnM08uEpnASMkssqy1gQ0x2VySlo4167PzK239cPl+ShMuMslqJp
         8qbHHPnA2h0EDN5JZa9RLqZM4mEzOyKpNrFHtnOH8dS5h+k+X2TzVN7UuIHkwpJpnJOT
         LCLiirDtkwtNgbOQNyJWxf2TDwSeMETyQ7EdHALsp1ruGwutOhPSzU55qfYSisNoG5lQ
         0dKA==
X-Forwarded-Encrypted: i=1; AL+hErELn7yBvLYzbJVdnTNxhJerFA4WmpPoMt4Rs9Yb3EUQodqgzZ/0cw29uDi+KyLCjEgMBtjYdbs1D+Sr31k88+5L@vger.kernel.org
X-Gm-Message-State: APuU4Z/n8g0b+ats66a95H5gYV6azd7e5j8IhD8hoTl0MiejcKVLoCvM
	824OhyY1NpquMQ6+NJvayzElPh9zAOpLMTyRvZHLMriTRcs0jTKPGIAY
X-Gm-Gg: AZFdTZfIL7hTzjvG6tMz4/ST/t/MNmg7PkuH1OaMozn3OOCHa6zzNDnI1ZS5yEPBMEs
	hGyqN1FBl6J4VnwaZCGWiDE93n4Xg+pMnTVN/sMNltKUwb6dPDoWE6MK+cZOshsNmsREFPXYnDa
	rj2r4EUi/4PCm9sAbaRzpSR07SNmuAC48dbfLel5qy2vqYWW13gxtCYanTOAhVfdPC0WoOGMGa/
	OlEsXcaLnwuzz/3mOEJ5VCdTr+R8jxA6Ehb1NCF69tNCyi/b8WLZ93j8tR03tX2uHLtwlDOXEO5
	9um9vjP7OZhpk7PzYu+dy3fz7o2/Ba9OPymp1zJZehs7QWOruF6uefQ46ampwftDGjZty4jhjFb
	qvXkcTcqKiOmzeFSAXkS71ZkWU8xeOYQbD8ZoQ7a87VBcOIDeZd6LZxljVvt4oYhje9ZLFm/lJ3
	e2qUmyyGBx6nwuGLB2g9a0Ku/S4HSBINtkrOkr89vtUVTGIVKjSfIG6ps26NSTqOw3Q4B1zrcR7
	X36X598A9CCIpLifAxQggz5wpQTpXLpEL+Y5jhqkNQRExxhs/swi5zWLRSuPMuo1P3z8krTY27b
	kZJMptHXWR4BdY56ZENssErmgrZ/jIKyl+Z2Jt8ngHgX4t9xc/ROfEqnPoqQUxeTWPc=
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id 5a478bee46e88-386f8688d11mr6671143eec.8.1795999506423;
        Sun, 29 Nov 2026 16:45:06 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:d35b:3044:ebeb:7d0c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm61951743eec.18.2026.11.29.16.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 16:45:05 -0800 (PST)
Date: Sun, 29 Nov 2026 21:45:00 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
CC: Athira Rajeev <atrajeev@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
 Thomas Gleixner <tglx@linutronix.de>, James Clark <james.clark@linaro.org>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v13_00/19=5D_perf_coverage=3A_A_?=
 =?US-ASCII?Q?harness_for_perf=2C_and_the_fixes_it_found?=
User-Agent: Thunderbird for Android
In-Reply-To: <awyyY4BlXb8lOrWX@google.com>
References: <20261125192312.34134-1-acme@kernel.org> <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com> <awxey0an0NZxalnu@phoenix2> <awyyY4BlXb8lOrWX@google.com>
Message-ID: <E26EB089-ECC5-404F-99C7-47A6A60A781C@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On November 29, 2026 8:16:51 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>On Sun, Nov 29, 2026 at 02:20:11PM -0300, Arnaldo Carvalho de Melo wrote:
>> On Sun, Nov 29, 2026 at 04:32:33PM +0530, Athira Rajeev wrote:
>> > > On 26 Nov 2026, at 12:52=E2=80=AFAM, Arnaldo Carvalho de Melo <acme=
@kernel=2Eorg> wrote:
>> > > On aarch64 (Raspberry Pi 4, Cortex-A72, clang 19), the full suite a=
s
>> > > root, run sequentially, measured 101119 of 232961 lines (43=2E41%),=
 75800
>> > > of 171070 in tools/perf/ (44=2E31%), 142 passed, 133 subtests, 47 s=
kipped,
>> > > two timed out and one failed (130, the stat test; 17 now selects an
>> > > absent CPU instead of an online one)=2E  The parallel test mode sta=
rts
>> > > every test at once and times out on the four cores, hence --sequent=
ial
>> > > and --timeout (18)=2E
>>=20
>> > Hi Arnaldo,
>>=20
>> Hi Athira,
>> =20
>> > Thanks for adding coverage support to perf=2E I tried this on powerpc=
 and it
>> > helps to see where the coverage gaps are=2E
>>=20
>> Excellent!
>>=20
>> > Steps and adding just snippet:
>> =20
>> > $ make -C tools/perf coverage-prep
>> > $ make -C tools/perf coverage
>> > $ make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"
>> =20
>> > Output of 'make -C tools/perf coverage':
>> =20
>> > warning: some tests failed, coverage is still collected
>> > =3D=3D> Merging 1930 profile files (3=2E7G)
>> > =3D=3D> Generating report
>> > warning: 2 functions have mismatched data
>> =20
>> > Total: 93762 of 212725 lines covered (44=2E08%)
>> > perf: 72088 of 152293 lines covered (47=2E34%)
>> =20
>> > Baseline saved: /root/perf-tools-next/tools/perf/cov/baseline=2Etxt
>> =20
>> > tools/perf (no tests/ or bench/), 100+ executable lines:
>> > the 20 biggest uncovered gaps, start here when adding coverage tests=
=2E
>> > --all for every file: make -C tools/perf coverage-table COVERAGE_ARGS=
=3D"=E2=80=94all=E2=80=9D
>> >=20
>> > =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
>> > =E2=94=82 File                                     =E2=94=82         =
Lines =E2=94=82         Coverage          =E2=94=82         Funcs =E2=94=82=
         Coverage          =E2=94=82
>> > =E2=94=9C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=A4
>> > =E2=94=82 util/intel-pt=2Ec                          =E2=94=82       =
 0/3244 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0=2E0% =E2=94=82         0/143 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0=2E0% =E2=94=82
>> > =E2=94=82 util/intel-pt-decoder/intel-pt-decoder=2Ec =E2=94=82       =
 0/3208 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   0=2E0% =E2=94=82         0/119 =E2=94=82 =
=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91   0=2E0% =E2=94=82
>> > =E2=94=82 builtin-script=2Ec                         =E2=94=82      9=
88/3221 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  30=2E7% =E2=94=82        40/124 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  32=2E3% =E2=94=82
>> > =E2=94=82 builtin-sched=2Ec                          =E2=94=82     15=
39/3737 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  41=2E2% =E2=94=82        61/141 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  43=2E3% =E2=94=82
>> > =E2=94=82 util/auxtrace=2Ec                          =E2=94=82       =
90/2035 =E2=94=82 =E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91   4=2E4% =E2=94=82        14/128 =E2=94=82 =
=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  10=2E9% =E2=94=82
>> > =E2=94=82 util/annotate=2Ec                          =E2=94=82      5=
92/2348 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  25=2E2% =E2=94=82        49/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  39=2E2% =E2=94=82
>> > =E2=94=82 builtin-trace=2Ec                          =E2=94=82     19=
42/3659 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  53=2E1% =E2=94=82       135/198 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  68=2E2% =E2=94=82
>> > =E2=94=82 util/sort=2Ec                              =E2=94=82      7=
49/2427 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  30=2E9% =E2=94=82        70/246 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  28=2E5% =E2=94=82
>> > =E2=94=82 util/session=2Ec                           =E2=94=82     10=
38/2690 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  38=2E6% =E2=94=82        60/125 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  48=2E0% =E2=94=82
>> > =E2=94=82 util/header=2Ec                            =E2=94=82     24=
67/3941 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91=E2=96=91=E2=96=91  62=2E6% =E2=94=82       150/180 =E2=94=82 =
=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=91=E2=96=91=E2=96=
=91=E2=96=91  83=2E3% =E2=94=82
>> =20
>> > For coverage =E2=80=9Call=E2=80=9D
>> =20
>> > make -C tools/perf coverage-table COVERAGE_ARGS=3D"--all"
>> > make: Entering directory '/root/perf-tools-next/tools/perf'
>> > every tools/perf file, tests and benches included, most covered first=
=2E
>> >=20
>> > =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90
>> > =E2=94=82 File                                          =E2=94=82    =
     Lines =E2=94=82         Coverage          =E2=94=82         Funcs =E2=
=94=82         Coverage          =E2=94=82
>> > =E2=94=9C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=A4
>> > =E2=94=82 builtin-version=2Ec                             =E2=94=82  =
       12/12 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           2/2 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/bitmap=2Ec                                =E2=94=82  =
       33/33 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           3/3 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/event_update=2Ec                          =E2=94=82  =
       63/63 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           5/5 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/kmod-path=2Ec                             =E2=94=82  =
     112/112 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           3/3 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/mem=2Ec                                   =E2=94=82  =
       34/34 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           2/2 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/pe-file-parsing=2Ec                       =E2=94=82  =
         4/4 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           1/1 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/pfm=2Ec                                   =E2=94=82  =
         6/6 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           2/2 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/sdt=2Ec                                   =E2=94=82  =
         4/4 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           1/1 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/subcmd-help=2Ec                           =E2=94=82  =
       79/79 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           4/4 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/thread-map=2Ec                            =E2=94=82  =
       86/86 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           4/4 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/thread-maps-share=2Ec                     =E2=94=82  =
       47/47 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           1/1 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/util=2Ec                                  =E2=94=82  =
       49/49 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           4/4 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/workloads/datasym=2Ec                     =E2=94=82  =
       19/19 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           2/2 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 tests/workloads/inlineloop=2Ec                  =E2=94=82  =
       26/26 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           5/5 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> > =E2=94=82 trace/beauty/fs_at_flags=2Ec                    =E2=94=82  =
       22/22 =E2=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=
=E2=96=88=E2=96=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82           4/4 =E2=
=94=82 =E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=
=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=88=E2=96=
=88=E2=96=88=E2=96=88 100=2E0% =E2=94=82
>> >=20
>> >=20
>> > Notes:
>> > - The default table is ordered by uncovered lines, so on powerpc the
>> > x86/arm-only files (intel-pt*, arm-spe, kvm) rank first at 0%=2E They
>> > can't be exercised on this arch, so the useful targets here are
>>=20
>> I think we can have in the codebase simple perf=2Edata files with Intel
>> pt, coresight records, sometimes we find problems that are relevant to
>> the most plausible use case for those encodings when doing cross
>> analysis=2E
>>=20
>> > builtin-script=2Ec, builtin-sched=2Ec, util/annotate=2Ec and util/sor=
t=2Ec=2E
>> > - --all sorts the other way (most covered first) and includes tests/
>> > and bench/=2E
>> >=20
>> > Tested-by: Athira Rajeev <atrajeev@linux=2Eibm=2Ecom>
>
>Thanks for testing this=2E
>
>>=20
>> there's another series posted that add more perf test tests, new ones
>> and additions to existing ones eggs will most likely bump the code
>> that's tested/covered in ppc64=2E
>
>Arnaldo, how do you want to process the series?  I'm not sure if they
>are independent or not=2E

The two series are independent, but I think we should merge the tested one=
 first, this series that Athira tested and provided his tested-by tag=2E

I hope the other one gets tested next, but IIRC there's some Sashiko comme=
nts I need to address that I'm waiting a while to respond to=2E

I have one more than depends on this coverage infrastructure that I'll sub=
mit after this one is merged=2E

Thanks,

- Arnaldo 
