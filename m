Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349880;
	b=rEQGSQSngWHb2kkzQIjK8uuQTsRhInHv+5SMrszZegueowD6RMVkJq/lUKzriX4fFiqo
	 zH+6jd7DjhxzNGySaWtJJhY+vGY29o/oZrGyQN9zdkWByTOrPwBkMWqjMi8hB3i+EdWcj
	 1B1Ytw4KJCy4YAK209M4HrYzWhky/53/W337pxEF7ncLBJEFFEnqUrPbuItqXAMcrct0W
	 yppqjwRJhC8uD26tHnBHoK3Lv4LLHvsyZnT9Uuk0tYKm9YMoapB8rDFviqwh+PXAEsPFB
	 j3XeLuYYkmMffanidFRYxe09v1I6uBeM/iHthVaWCvQJVo5Qoja3OolDVWUplAboEYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
	b=13SxXXzzyzzblSjuazsKWTakaajG1zpmhnozLx5In2dQu1ClLy4raTexphdQfwigM1HN
	 MuxjoTJLhXNr1SIGRQ0ZTw6Cxgq343KPDCj2eAMwr+OAO16ySTBT5tP8OgYpKLdJD58m1
	 DTVNidFda/mYS+3+GUFEK7nKPMF4urJNg4MRLGF24tBJNiASXeMuWe8QBu1eSb2jD+Gid
	 +WYK/fs8VFmf9nXbBzJTUnrpqXxB02s4gAj5vpwJKtYBtPvcucJpXk9Yby0h321aqQyYX
	 1zyZVjs5XtcKUXZ7jcAvT/FuQHHKBudL4y1MATLWfm8V99NTcy2Q6oztYzI8isb2dVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482B1606A338
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 02:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482B1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so318458b3a.1
        for <linux-hwmon@vger.kernel.org>; Thu, 03 Dec 2026 18:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349879; cv=none;
        d=google.com; s=arc-20260327;
        b=DMPhNNVwPHDtt5LZAS14rSezzvlv9s9fKNHjucfHxgxQSN5VQgBKNDrKJeGqLzEXtJ
         okE6maybFqNsOzUZzSNHrp1zEMTUcJl5LAARBvafwhIdRdik1zLhl1GPe1elHuw7UBQf
         hPfBK1YkXRt8cNpnMtMsaTWhOwXhwoljx7UPeQOdF7rJKwLZ/U0e9QVAMBVhXHeCHVSG
         L+HbGx0vxluCm97KFtk1bL/QTc7QDKdya99bCaSZh+/6Ph8Lve31TQcugifQ5ageLf2F
         FkvNWj1M9+Vhwpn8Zgee+36Cy9SdxNThTAQ+D4WkigRmBvqlC92mK610hvAB1pK1XJKF
         cTgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        fh=ckwKrfBMcO7So5dhy14RkkFbrrUWUpc/uFw4r9mUbbI=;
        b=Quh0pfKAX3gdn8hGtqE7VWqke30IrkAJJ2CnCyF33WdMHhc4NuOQ8gV+xdAYw3t4cG
         grR0Fvf8c3N0PeMJuTnVYEhq917xw+Oipki7Jepcc7l5WpQWXQt5pVRI2W3Ei6hi+ag0
         EnoKi+8SqQ5VcL76szLIa6WguE+evm5WNOn07OqUR1mnUcHkXeE296ru3b+cFVY3VDZH
         oU+JlHA4cciro/rW1tWXJqLJmItNTRdGZYw5adzHzADgTMq0wY23dRIWdCJqpubrIWDf
         m8pxhTJUxbevcFxqC6G5bVRbciod//V4Lpply9f0l7y0oGUYgh3boX05vS2k098PXW9j
         Anlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349879; x=1796954679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=Dke+lFBpJqQn8Y+lfn+qyTWcI63WHTtCnFrHN4jgrPOPQvn+kxClgIzd9deeUTCBCO
         AY8bYh/mjSB3KG8Vg5M0uxHt512mC5nhDEIVBk88hOqPynwr6/Qk4uqINaorxXxWzTjO
         95g+fBgYPaMN/iY8249/1BzY+PI7AwEFgQQBJxsKY1MVtVLAnSUC1f+Q12ioZf+TP6SK
         wvuMKQrMGdEx+OyVnZKghan4jr3jx1bvyfl0mPnppTt5ugfddI8/cKSzWwZhEON4cZOy
         eOVjFAy2RSDsWk7NdaoExjG2uUdTaTRne34+R7zxZG/edfV6JncBv5BFT9rIv9+iN670
         AzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349879; x=1796954679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=ksdgp4rvCMdk/HxY72Yj2t8sx6oD0rfao+PZOpdtiEzwlpsK+vcgDdQ3hD9ff4LcBX
         g5PuGq+pcxjvG3DnoY88Q9eWKNeqiooTkijPfzMdC+GbBRZ20JnjZvV+ja4sGGCE2lxj
         TmZ05mphMt0XDeUx+v58nqwWgaiq1TLE9N7Y0B1J+BNivns3eIAeEBNR9M6H0/xRbpQQ
         HnPQZENNIXfvjS0uq26TU9DZwk/r6zbZIowVLCaVmZ08UTqV/vZnF8iKJTVfglfo8bat
         K7H2gD3Lpcx0ibn5vVD9RyYwq6+eGM7vGiYt/lpRjaAbWm66fovhBxdmK2WDb5epdpU+
         1Ikw==
X-Forwarded-Encrypted: i=1; AL+hErHeqbwx7H6OmSQXNTPly7DV51nEQ+9uBO5PtBSj1/H+7twhW37Ye3I8UahEl3onOu2xDpQT2yJ+NtUjqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z95uJOUlzy8xW/V7CsKAu6mleRRMwpWacUJ4WUpmSgV3kqyPwfB
	2o57v4TIPF7nnLJ5yp59td7lCYPLwYh122hZKDNm9BZlYFsESnhCJ3DBUwlCXvrpPKcnEiWXRdm
	Y/uO5TCU+9N4vDKcIb0xoHgJrVQ0Igfs=
X-Gm-Gg: AZFdTZfFgsA/PejfP2lHXRRVOxNdxXZmkC4RvFQKg9XmzeLaJjuHDrYyKyAGPk1usq5
	ypNXtlnjfA3WxtGfV7STeKfCHYV/z+gjGWgj5Rse3a035UC7Cw7cqwdycmlM4av8CfObVbVvD0u
	2fG7NsibDQTkhd874kwm9a1/IXCxrpoQkmDFlT80GIM9txaKc81jHNdc3ftNa96DogIr417/K07
	jADun8417VaGgwPpQmbGnDwjc6z+o9Py8fwF6qpkXKpIdMxwDWfzRjKgRsfuMv2od5gAd0ARH4o
	BWQmUSJ5+lr2qJVbJDkXivu8yr+WrQqNJNcbffKOdQOpa1phVs1CPBJVfoioGsFezFUSHIQbEB0
	C32Mj4tgoITWkOHpoUbSnNF+VNl6pKjuLTNckmzw=
X-Received: by 2002:a05:6a00:950c:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8de2752b9dbmr763325b3a.0.1796349879389; Thu, 03 Dec 2026
 18:04:39 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20250511204427.327558-1-lkml@antheas.dev> <20260803221614.59324-1-derekjohn.clark@gmail.com>
 <20260803221614.59324-2-derekjohn.clark@gmail.com> <f8b2c85a-2800-c9a3-4e56-7af4c53823e5@linux.intel.com>
 <58a9c644-98c2-47ee-b083-0d5b19fa5053@roeck-us.net> <CAGwozwGdwhE6Sm6oa2uxx_sHfFNQ6fHYnAhYHkEPQcp_Yb=Z6w@mail.gmail.com>
 <CAGwozwFUTagam+dr0SXyziAMz1MJKcYMYUgrogFcmvEaE1X0UQ@mail.gmail.com>
 <CAFqHKTmQ2R-UAP9rAZzoxe=p-T1_JKPU1NaQ2ijrVg0RXZEHUA@mail.gmail.com>
 <CAGwozwGUAEb4Q9pfd_+aXMw2P3qY376F+usPHdUFO5Q6mV_ATQ@mail.gmail.com>
 <baf91d42-13dd-41eb-88d7-d6311ee0d9f9@amd.com> <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
In-Reply-To: <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 18:04:28 -0800
X-Gm-Features: Aa3M54rrUfoMDhMgP04cVSa7uZfNTtVUeHwTlWjiOnGXbmFw4DATopiU7gsPmUM
Message-ID: <CAFqHKTm=iJrLzHVUma1djb2W6AUF+B_1oNK16GdmM5nJN4-haw@mail.gmail.com>
Subject: Re: [PATCH 1/6] platform/x86: msi-wmi-platform: Move guard out of
 switch in platform_write()
To: Antheas Kapenekakis <lkml@antheas.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Guenter Roeck <linux@roeck-us.net>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	W_Armin@gmx.de, corbet@lwn.net, jdelvare@suse.com, kuurtb@gmail.com, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 9:44=E2=80=AFAM Antheas Kapenekakis <lkml@antheas.d=
ev> wrote:
>
> <snip>
> > > SimpleDeckyTDP uses a combination of RyzenAdj for AMD and RAPL for
> > > Intel. When set to 7W, users report 25W power consumption when using
> > > the kernel driver and 15W when using simpledeckytdp on A8. 15W is the
> > > correct value for a 7W envelope on an X840u APU.
> > >
> > > STAPM should not be required to use or deviate from STT. Both of them
> > > should have equivalent behavior and match ryzenadj as the underlying
> > > DPTC hooks are the same, ryzenadj just accesses the mailbox directly.
> > > Using STAPM is a workaround for buggy vendor firmware that does not
> > > control boost values correctly (SPPT/FPPT) and is what the first
> > > generation Lenovo Legion Go did as well before they fixed it.
> > >
> > > STAPM as a workaround works because it uses timers to control boost
> > > values, so they decay after 2-3 minutes to the steady state TDP set b=
y
> > > the firmware. STT boosts for as long as the device thermal envelope
> > > allows. STAPM is deprecated by AMD, only STT should be used going
> > > forward. +CC Mario
> >
> > It's up to the OEM to decide whether they have programmed their firmwar=
e
> > to to use STT or STAPM.  They should not be used at the same time.
>
> On BIOS configuration, not on runtime! The patches here based on RE
> configure STAPM on custom mode on demand. I did not even know this was
> possible.

Antheas,

The DLL is a bit opaque, but from my reading of it the expectation for
1T8K is that STAPM (They call it AMDSTAMP) will be off for all custom
writing. That is what my A8 patch reflects in this sub-series. When
setPowerLimitAMD is called it checks Should_ResetAMDSTAMP, and if true
it sets Is_On to false and clears the bool. This is human readable in
ILSpy on the API_UserScenario DLL that comes with m center if you want
to check my understanding. Another read on it would be good to clear
this up.

Thanks,
Derek

> The purpose is to make the "custom slider" behave. Lenovo did the same
> thing on the original Legion Go because they were not setting boost
> values, and STAPM decays to the correct value eventually. Should we
> bake this in the driver?
>
> > If their BIOS/EC is using one and reverse engineered software is using
> > the other, you will expect problems.
>
> Correctly implemented ACPI should 1-1 match both modes, so we do not
> care what the manufacturer did. Caring means their boost values are
> not being properly set.
>
> Antheas
>
> > >
> > > This points to a BIOS firmware issue. You should consider getting in
> > > touch with your MSI contact for feedback and to plan a fix. I do not
> > > have an MSI contact. And yes, I am not happy my users have to rely on
> > > third party unvetted plugins for basic power controls.
> > >
>
