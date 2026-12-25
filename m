Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217867;
	b=f+Bc+ptPeFD0oMChCWIwcRwooSQ7IoJjUiwxHQHRiamiHr3l7wdF+zK6qmzVcBahKrln
	 jZwSeG8L3SwY/OsF96T7wjrW5eIsn7ZnUX0nu/I3HZKUt1flLFhJE4dT6BUCKEjSvxAB6
	 KqCkjqLsk2ydXcVlMhMtjq0HJB70byS0JUKb6icdOL4ZJdmKL+AvITDL4CnxbWV2MawwV
	 c3ABvOKjZL16oFDgp29a6bNbBOpAGrr2FaAYQZ7SWJLUOtT/zKK/Tac/vqd0cbNOfxFAZ
	 J5OKtyJlYhJcpIlChcWAKznfUlsNKloOXYK29a5Y03xNH30X6Ri+fPI/NvQhBRhjxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217867;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kDQnmTgLAh4qrDhre+H0i2BvYY3qs46lViehju+0WqE=;
	b=08YCnMSnMQpPeMm58LY0/mnRF/QF5swua5OEAiqE0w1YNB4XCoM7kY/zmA0aSfRjGEFh
	 gccATjgs+QzWQOvQzdDcrxr44pGgA1GCMZxGete1MMpjzcpYiaj8iNYFZzPt4fOKAS+fQ
	 6IUCORSkk83PlA6m5qOdIgTIeGVWHIRA2wloSJB8aWUAel16thYAaSJeZiMOklfYGOUsd
	 S9AGhjELuDl2DEJMbG1QchNV7RHfLCvhegaqyt8tB3xYEzOJslKolhuzC7bW34kOOEbZq
	 i3JBtmvTLUFU3f+KZzY/x4QUaWm851phirsZ9gprjlru+usqAFW/anVWCGIepZ7HzIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=2p2xBUW6;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197B0606A31A;
	Fri, 25 Dec 2026 16:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=2p2xBUW6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=kDQnmTgLAh4qrDhre+H0i2BvYY3qs46lViehju+0WqE=; t=1798217866; x=1799427466; 
	b=2p2xBUW6DCbi4vhCbCwdtN9lcaI+3d4erRDPcV+/rFpYk5y9yUUpFwwnlncIdLj/DBuF/CEEUzv
	JpsHOSI/x43mdR/3/QupqReJUZrwrPzCzp6D0FaiXqk2alKsvoTwtTsge8XgYTnjr1UvOUDVduCUM
	lVcxVL/ocgWASiLs50ZA3vWkdSn7a4o41MiHBNuswKUaWRzkNSSebdlgIBSBGeDZba5o+vmsQSppq
	bdfm40e65GmWheOTeLoSpQ4F8VSi465njadD5oOjzfvo301YGbht725qg+LDtpJZf6mYdj4W1mZNH
	smuSC+XSnDtFpHP3FuRFA38NNVZodPnTMOiQ==;
Date: Fri, 25 Dec 2026 17:57:19 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Asaf Nuri =?UTF-8?B?QmVydGl6bGlvxJ9sdQ==?= <asafbertizlioglu@gmail.com>
Cc: linux@roeck-us.net, yi1.lai@intel.com, lkp@intel.com,
 oe-lkp@lists.linux.dev, michielvanbeers@gmail.com, pmazzini@gmail.com,
 git@hrdl.eu, antoine@ayakael.net, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Message-ID: <20261225175719.140cfbe0@kemnade.info>
In-Reply-To: <20261225130416.509600-1-asafbertizlioglu@gmail.com>
References: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info>
	<20261225160117.6ef938ba-lkp@intel.com>
	<20261225130416.509600-1-asafbertizlioglu@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 25 Dec 2026 16:04:16 +0300
Asaf Nuri Bertizlio=C4=9Flu <asafbertizlioglu@gmail.com> wrote:

> Hi Andreas,
>=20
> On Fri, 25 Dec 2026 16:17:18 +0800, kernel test robot wrote:
> > kernel test robot noticed "BUG:KASAN:slab-use-after-free_in_mutex_lock"=
 on: =20
> [...]
> >  hwmon_device_unregister (linux/mutex.h:253 hwmon/hwmon.c:1299)
> >  coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp =20
> [...]
> > Freed by task 1370: =20
> [...]
> >  kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
> >  device_release (base/core.c:2640)
> >  kobject_cleanup (kobject.c:689)
> >  hwmon_device_unregister (hwmon/hwmon.c:1288) =20
>=20
> The new block at the end of hwmon_device_unregister() takes
> hwdev->lock after device_unregister(). If nothing else holds a
> reference to the hwmon device, device_unregister() drops the last
> one, hwmon_dev_release() frees hwdev, and the following
> guard(mutex)(&hwdev->lock) uses freed memory. The "Freed by" trace
> above is that path.
>=20
> coretemp hits it when the last housekeeping CPU of a die goes offline
> (and on module unload), but it is not specific to coretemp: any driver
> that reaches hwmon_device_unregister(), including devm users via
> devm_hwmon_release(), can hit it if the device is freed before the
> mutex is released.
>=20
> Taking a reference for the duration fixes it for me, e.g.:
>=20
> 	get_device(dev);
> 	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) =3D=3D 1)) {
> 		device_unregister(dev);
> 		...
> 	}
>=20
> 	scoped_guard(mutex, &hwdev->lock)
> 		hwdev->chip =3D NULL;
> 	put_device(dev);
>=20
seems like a convincing solution. But it seems that the whole problem gets
solved by using a hwmon -> iio bridge, so I will not improve this patchset
unless that bridge approach gets rejected.

> I reproduced this in a two-socket QEMU guest with KASAN by taking the
> CPUs of the second socket offline, and by reloading the module. QEMU
> has no thermal MSRs, so I used a coretemp build changed to return
> fixed readings. The KASAN reports are gone with the change above.
>=20
> Clearing hwdev->chip before device_unregister() looks simpler, but
> the thermal zone callbacks and pec_store() still dereference
> hwdev->chip until the zones and the pec attribute are removed inside
> device_unregister().
>=20
yes, that was the intention to put it after unregister, just somehow assumed
that a reference is still there (which would be the case if there is a cons=
umer).

Regards,
Andreas
