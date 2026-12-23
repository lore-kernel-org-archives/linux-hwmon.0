Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069229;
	b=JObmr+Qe0iv/vWOrtB79OsAcM4pnaHvXexzW97rYeWLQiCY49BreOtiMaPQEnWz5QJ9d
	 YMrNwHXCGD8o5/3isEyKoy7WKtj1BRFQ4BtdRcJWkOgp1E8njMbN9mxrD7ELSnrPK7y4V
	 O0XNNYHLopU7rn9dQmQb0wMuau6jbWY7wdpQ6kcSwFpmQsBWt/8Fw7Oh8gsb60nbslpZb
	 oHgexOXuI8xNLnN2tLIoHZBYvd++AJYUW8poNukpwPIV+k5Qjbh/5718GlHFitw0vtohe
	 2Vsz7YdDXz+HU1rPfUEjdYDyZCM4TGOilMudmB8D4hPgZE4zrRKaeKjek8JP1D826Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
	b=iQvwk/2sQG//zkRsU03zpu/IYXqU++iil7wPNE2FclzwFqo62DvYVlkE5UNwySS1n4WX
	 mQTBtmXVse032C/1yyzO0fErq43hqiTDAmIVDA5JDkBuua9WHpOFLJuhCRxG090uchU74
	 9m4gGE6wvCt1G1ONamSAR3VmG7Ft0ei10NpdJf6azLCbFxarjaQNN8FrXOM+BkYIqGJ/w
	 nQjdZCQHqBtnR2vAscPlemDQ8IdX94BXlxt3YEs7D9Veii1A2oprWUyiuIm1vY9sKpLYO
	 hkMLSWG164Bu4JC/tjHGswdAESmlJivK8RE7Em5skknzBcTIalgwbR25Cgf/HDt1h3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w80/a+P/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46E3606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 23:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w80/a+P/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so1676036f8f.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 15:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798069227; x=1798674027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
        b=w80/a+P/czuziTyrS3D/dbgXznjrbgwlrHqkbVVnBl1oRaWQaDzCB4vPNsmb3yXVhU
         5ngLSJ/TowP0B0R7XzbH58dJ22b+u/2t6tG2kxpKZuA00+JEngfrthAGeFzpsYralxim
         g9KBLLYOYaawad4pl33RxaLPSsaM6aCWf1Ao0F/kAgTC2In3YWTh2HXfWKeagMmPE6KJ
         mDPGBWd5rSXTvL2kZK8LHJ+Y5pnF+amK2wiMZA+GGvBa96p8D2qIHi1TSXRBdsmb8iYH
         OVio+rmKbqyMR9CyU0jlhlDQwpsfjfgt/WKF/kSiW5hH8jTyi/AvqxXvdoZEdswyfW48
         +JWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798069227; x=1798674027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
        b=euu1p/re4f1pniTpDM++pef3WL20yyhWP/J4aBBuEJhxd+060ZBKRy/BdbmmZCWADf
         Qmll0x0g69Edpq2cgighiGOhSRm+BHtCew7nlh51r0t/UHWJfLTqWVtMwswf7OVYprwY
         NttO8G7QUS0fZHb+hSPplOFvOE35KNaokGVfXZNd5Rvq2XQlYtAH5+cVf7Nf+eVawLk4
         DIe3xG/vOCI5lswPhfpnw1mP6NJjSgLiZmZREefs4WQQNRKWlXOCjZBvxu2qxQPZde4H
         UOwBNkJxT3i9Ber7EiipDJyFzeAlygG/nP4+tari0M35UuSJ/aWeN9iUMasRfbLkEY3d
         oz5A==
X-Forwarded-Encrypted: i=1; AL+hErGWl1RW9YZ45rq40Y+YIZRHIVy+jwHmNLFye6gQmbXyYmJXhgncuFCGnBBh/GyGmQnmzHohAy9+YQGtiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0C9TWygV1UK8pC6850zx0byI3MnOJIkeiu3j+KcV+MdDlvImU
	IwoSmf7xGpxiY4mVyrpI5R/DYfbAwVN3DDaa7MNbk2nE6qmlPWxr7Chg
X-Gm-Gg: AZFdTZfd0yAPD1e2qmmzmUTvv56tGCXbq7Nt+2DnS/ZHad796W1jp5jpDIFywVD/p1M
	+FuUVe6UTK5AGzI07V6N9ZdShkwGLWUAO7KsJXwBDxlvyfawobkH4aeMG0IktTc10qqj43+D81i
	sM6FyfXlwmQ8FMTYzUZFsKfFNYBIrFccFCY/l1wnjsjkuKKBHPiA5GsbWWtde8cdw0gm1zWEhM8
	KavWBHHummBBnrX0M6nsi7yUBNbVK2CHuAp0vNUkWrMUDD34wnmrmc3+WQRDKnG9q+/mf3LIEyE
	v0LIOS6nZl06E0ybdn7wz4YduJ6NyikCHEDDGNze168H1qG4aWeOPN1l3Y7Z2EigO1hBp6XgYXh
	qvnf6WLzSVAYszvPKSj0+7px0zCxpg/ROPO5KjwLO3JrPcbQiedKxzZL1BhJNNgSUhlZ570Ymxs
	zFKUsUszjxhR/fwBD6Whxtsf93lVI1vQTYNAyIYGidtEZLHNYesJulW3myKcREIZ1NSJSXjFAil
	SUWliXPWVjNqKnLx0xlsQtIMR08R+tfTeb5L0Gb0a8OcXH+SmGBOwmKzWm1J8SDk69Vwdb+BMsj
	VQQq1MbMCDfgg8QFtaZFGsxt5l9s6mCHbfDN1x66S2fC53/YUF6WSmaqC+o/xBj5JkQHFfUxuYA
	SWZN9EE4p0ekjcfk1al7aVrgDH9UAbx6FtrWbIGWKGO1gTeaNqcs3gQhBbxBuqpVF0DGH4wrpf9
	HtChf6ibs=
X-Received: by 2002:a5d:5d0b:0:b0:4ef:f2ca:9793 with SMTP id ffacd0b85a97d-4effe8bf85amr12609978f8f.14.1798069226794;
        Wed, 23 Dec 2026 15:40:26 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm8895829f8f.45.2026.12.23.15.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:40:25 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Jia Ston <ston.jia@outlook.com>
Cc: Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Thu, 24 Dec 2026 00:40:24 +0100
Message-ID: <20261223234024.1422864-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223232141.16172-1-punnaysharma805@gmail.com>
References: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe> <20261223232141.16172-1-punnaysharma805@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Punnay,

On Thu, 2026-12-24 at 04:51 +0530, Punnay Sharma wrote:
> - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
>   Capability Data 00 says that the speed can be set. On a write, the
>   firmware does nothing (3 dumps), writes it to the EC field that the
>   current speed is read from (7), or writes only the low byte of the
>   RPM (6, 3rd point in [1]). So I'd show fanX_min and fanX_max for these
>   fans, but no fanX_target and no pwmX.

That makes sense for the 82XW, where the all-mode Fan Table Data range
is 0-5300 RPM for both fans.

One thing to watch when populating those limits: with Rong's v2 and the
Full Speed patch applied, lwmi_om_hwmon_add() treats any fan with valid
min_rpm/max_rpm and LWMI_SUPP_SET as tunable. If the Fan Table Data
range is stored directly in min_rpm/max_rpm, the fan skips the read-only
probe that clears LWMI_SUPP_SET, sets has_tunable, and disables the
global Full Speed pwm1_enable even if fanX_target and pwmX are hidden in
is_visible(). Keeping reporting limits separate from manual-control
constraints (or gating tunability on Fan Test Data / module parameters)
avoids that.

> As you agreed after Vladyslav's test, I'll keep -EBUSY for the auto
> points. My laptop stops following the curve too (see below). And in
> extreme mode, Fan_Get_Table returns a fixed table on 25 of the 32 dumps,
> not the stored one.
>
> Ston and Vladyslav, is this OK for you too?

Yes, -EBUSY outside custom is fine with me. On my 82XW (LZCN45WW), a
table written in another mode is ignored by the fans but still returned
by Fan_Get_Table.

> So pwmX_auto_pointY_* would show the curve that is stored, even if the
> fans don't follow it, and a read-only driver can't see the difference.
> I'd say so in the documentation. Is that a good idea?

Agreed. I saw the same after switching custom -> balanced -> custom.

Leaving pwmX_enable = 3 for the write support series sounds right to me
as well.

Thanks for testing the Full Speed patch (and Rong's v2). I have a local
v3 of Full Speed with Rong's style fix and small documentation
clarifications (smoke-tested on the 82XW); I can send it over if useful
for your series. When you fold the patch in, please keep the AI
assistance note from below the "---" line.

Happy to test your series on the 82XW whenever it is ready.

Note: AI assistants helped review the driver code, run the v3 smoke
test, and draft this reply; I reviewed the results and the reply before
sending.

Thanks,
Vladyslav
