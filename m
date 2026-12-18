Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620761;
	b=WBKB/DFFAN4LoGrIo8biLjO6DeB3z8Azm6kyGrz7CRRzuprpFvpfjqPihWR1eZ84plE+
	 9hN0ypm1D2RZax27bx75fO5u+dVa7sgIhDRCaSmlfsFzb10ekqsLE28BVChYjlB6VzTDx
	 t6qqaaclH2uV5lMZweRCbneQjDIkD4B8Iy3Z/uCAam+dTauYp2behXi3preSFDqHAaGNM
	 jntT0EpAJvTrgH2rkoIEB1/PCyM70I8cikRtucCyVRav9+L8Tez4tCd8HX0SVHiPRDKOV
	 iUlasaUTpASY4sbWEgw6Dl3TD4nGwCml6JYGrTMGzcY5jRZ5GqQ4HxYEVX13CsBJ8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQLYMy/C6KBsQi41BefZui+GVt6crLuCpyAalzHt/CM=;
	b=eGrB5z/yDKYhLWTqZrcLU42FPjC27nQ6uSHi+HrCRj7+n0EtRYqooQAaATCUKE7EW0/O
	 5Q/dcyc46XsHIYJQIyAFeJOaaKjgePk/7Wg8JuYrbNlNJuaYgSPw8XL3LfKFBVSxlVWmZ
	 h0HaO0w960uEMAwe2xEL6ZIdJmgqhSMUhzxvbV6CAl11c+XUSyn3msJOFQAqPUpvltK7W
	 MlHiW/dQCbU4Ykkr3o9PMgJ0rJiL0aizF+U1gtjJ/79cJnwKw+QnjGy9z9nWeoVIGB3F+
	 UYPhsvdRdrTqwojym6Ar4cK5dHcqMxzCmvlWHOJjqku1Pa7zDq+IynxrG8H82i4cDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVQROLw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACB9606A331
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 19:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVQROLw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF8C1F000D9;
	Fri, 18 Dec 2026 19:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620760;
	bh=KQLYMy/C6KBsQi41BefZui+GVt6crLuCpyAalzHt/CM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gCVQROLwpwkjbzbUOTfjz+X30DZC5mE5jOeSqCcbyPXYUXgg40aWOY2+3Wwjk1xja
	 yQKusi/3ImGwkc//cfHyi20gglTrYP/rB8nQdxh3je5oTUq/Zx+c+FM0puf4NcyiLX
	 Bl+AbI6++yJrti0CJVZK2+tl5t5KbEpebQqSMUUoWuwOHjuAMSkdKp4DhS9IxU7jgN
	 HuffAICD+Gdi9gi/aFVl/G5Sa/zvVfXktYwXfrUeetuYbyQm0urNyn8ggj4jA0N4EP
	 QDfe447NCIMj0qOg45kkJ3bFPZUXSyTLhhTsCVD0eyd1RJaXYpKWkRWb0JAdGmgjm6
	 w1GBQxwy+m2RQ==
Message-ID: <sashiko-outbox-278475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem
 registration support (HWMON_C_REGISTER_IIO)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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
Date: Fri, 18 Dec 2026 19:06:00 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("hwmon: (core) Add hwmon_has_chip_config() and decoup..."): 2
  potential issues (1 High, 1 Medium)
- Patch 3 ("hwmon: (core) Add IIO subsystem registration support..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218184630.3957=
362-1-linux@roeck-us.net
