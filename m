Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266394;
	b=dUcn0DLNNZWOThXQrbL7o6b9n7Fpun9o9Fuu6CWr+Vr7HTNGyDtHEfquFWAz/aoJOY6/
	 44ZsL/7KhVhp2/WNfwAHXX/Sgjd3iTj7fjeqKnX6+zqD8Lfft5NfdYiAJxZ8urHQRAseW
	 WIGPhL3SgzTmgp9kZFO6Efsjapnf4Mnr1IcLxXglqkc8r/AG7Wil9tnsqb7GyW4SfIXTp
	 6+j+GSjeCkYyjkOk/MKsf9ZbMknpBdvBVgYepFHlg8i2x0+YiaggwVEtT8mRt6X+8GBCp
	 88c+BQNnpAD6R4wuZHIlgVYlQ7PPuqhRZXkivTK672vaBooFmAp9cvj0HrZwI2FcA/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kRrl1Uq8YSH92SPaid7jgw8H8kKo+JzLoeTbOsA/bK8=;
	b=fWe2zvSpknV11FZuQdtTe2f5LHXVRumEdu/YjtOzIguoQrkGV6jUOXvjr3+CsFo9P0D/
	 28TccSw7wy2oQOpXjXNqru93Y7TUinN826p0q4xEDkDONvX7iT0z2K3Kv+LrGCPVHzRiX
	 qU+bHFwSWqS3sdG9p9J7X8JwBdf/BSpVu8BwOGSO2rjq/sTQyVeBm8UPerJ9G8xuwnxhZ
	 5OWIKLUVAhTG3hadM2PH1ZV8teLyducobG3ZLzhJtUN9f7Rz57NdxEP1HJD0LhDokBjdQ
	 MnKyftWDe3EBjijxZHMVxd1e2zc5l4yeEaGGxGV370JIBkvlQLHWoO6iA4GYLAzXz0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huGJpQ+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A0C606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huGJpQ+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA411F01564;
	Mon, 14 Dec 2026 16:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266394;
	bh=kRrl1Uq8YSH92SPaid7jgw8H8kKo+JzLoeTbOsA/bK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=huGJpQ+iGULWNOSzui/q8BUn4km4yVQQlaTt1/7ekCKtSEKrqyIZ7TVnh+8AhsjfU
	 J29hMsqdPmJ3l2C0BTkg3VWquwBm785M0l47DSwdur5V/LxZhtdR5hNxQWuKnZTkpf
	 ctOFEu4wPpvMTQGr1bCzJahShFIBO5PQ6mXIUyT7eMpWXZX5zQ7uz/+zlYgk73fXJv
	 N9Gl30nefZcoQfmxEMHSxa7jUw6uL2QLICFbqXmlCV2NvzGqljalpSIxBm/rKLNgzu
	 30qWxiLWfCCatkOol79hflHZdGMvNX7iMAcT2vsnenaYoCVQw3shsFmkCz8eTjTP7e
	 3uL8vDSfkGMlg==
Message-ID: <sashiko-outbox-269027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] Documentation: ABI: testing: Add
 emdoor-intel-wmi sysfs ABI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziqiang Xia" <xiazq123666@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-emdoor-intel-wmi-rfc-v4-1-220a659792f9@gmail.com>
References: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
 <20261214-emdoor-intel-wmi-rfc-v4-1-220a659792f9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:39:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation: ABI: WMI sysfs path -* suffix misses legacy
  suffixless names
--

commit 0f30fd85165e9cc3d6ad3bd082ded0b554af31ce
Author: Ziqiang Xia <xiazq123666@gmail.com>

Documentation: ABI: testing: Add emdoor-intel-wmi sysfs ABI

This commit documents the read-only touchpad_enabled sysfs attribute
exposed by the Emdoor Intel EWMI platform driver and adds a MAINTAINERS
entry for it.

> diff --git a/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi =
b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
> new file mode 100644
> index 0000000000000..9dd1c6d6c3dde
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
> @@ -0,0 +1,7 @@
> +What:		/sys/bus/wmi/devices/0B30FD67-1B62-4FCA-B10B-50DC7ADE6A39-*/touch=
pad_enabled

[Severity: Low]
Should this path use [-X] instead of -* after the GUID?

When CONFIG_ACPI_WMI_LEGACY_DEVICE_NAMES is enabled, wmi_dev_set_name()
omits the hyphen and numeric suffix for the first instance of a GUID.
Because AbiRegex.re_whats() translates -* to require a literal hyphen and
word characters, this What entry does not match the legacy sysfs path.

Other WMI ABI files such as sysfs-platform-intel-wmi-sbl-fw-update use
[-X] after the GUID so both default and legacy names are covered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-emdoor-int=
el-wmi-rfc-v4-0-220a659792f9@gmail.com?part=3D1
